import { Op } from "sequelize";
import DutyAssignment from "../models/dutyAssignmentModel.js";
import * as routeClient from "../utils/routeServiceClient.js";

const running = new Map();

export function timeToMinutes(hhmm) {
  const [h, m] = String(hhmm).split(":").map(Number);
  return h * 60 + m;
}

function nowMinutesVN() {
  const now = new Date();
  return now.getHours() * 60 + now.getMinutes();
}

function todayVN() {
  const now = new Date();
  const p = (n) => String(n).padStart(2, "0");
  return `${now.getFullYear()}-${p(now.getMonth() + 1)}-${p(now.getDate())}`;
}

export function isShiftExpired(nowMin, endMin) {
  return nowMin >= endMin;
}

async function stopAssignmentAndLive(a, liveId = null) {
  let idToStop = liveId;

  if (!idToStop) {
    try {
      const live = await routeClient.findLiveByAssignment(a.id);
      if (live?.id) idToStop = live.id;
    } catch (err) {
      console.warn(
        `[autoTrack] Không tìm thấy live cho assignment ${a.id}:`,
        err.message,
      );
    }
  }

  if (idToStop) {
    try {
      await routeClient.stopLiveVehicle(idToStop);
    } catch (err) {
      console.error(`[autoTrack] Stop lỗi assignment ${a.id}:`, err.message);
    }
  }
  running.delete(a.id);

  if (a.status !== "completed") {
    await a.update({ status: "completed" });
  }
}

// ═══════════════════════════════════════════════════════════════
// SPAWN / STOP — mỗi 1 phút
// ═══════════════════════════════════════════════════════════════
export async function runSpawnStopTick() {
  const today = todayVN();
  const nowMin = nowMinutesVN();

  const assignments = await DutyAssignment.findAll({
    where: {
      date: today,
      status: { [Op.in]: ["scheduled", "in_progress"] },
    },
  });

  for (const a of assignments) {
    const startMin = timeToMinutes(a.start_time);
    const endMin = timeToMinutes(a.end_time);

    // End_time là hard limit: luôn hoàn tất và dừng xe khi hết ca
    if (isShiftExpired(nowMin, endMin)) {
      const liveId = running.get(a.id) ?? null;
      await stopAssignmentAndLive(a, liveId);
      continue;
    }

    // Trong khung giờ ca -> spawn nếu chưa chạy
    if (nowMin >= startMin && nowMin < endMin) {
      if (!running.has(a.id)) {
        try {
          const spawned = await routeClient.spawnLiveVehicle({
            route_id: a.route_id,
            vehicle_id: a.vehicle_id,
            assignment_id: a.id,
            start_time: a.start_time,
            end_time: a.end_time,
          });
          if (spawned) {
            running.set(a.id, spawned.id);
            if (a.status === "scheduled") {
              await a.update({ status: "in_progress" });
            }
            console.log(
              `[autoTrack] Spawn assignment ${a.id} → live ${spawned.id}`,
            );
          }
        } catch (err) {
          console.error(
            `[autoTrack] Spawn lỗi assignment ${a.id}:`,
            err.message,
          );
        }
      }
    }
  }
}

// ═══════════════════════════════════════════════════════════════
// MOVE — mỗi 10 giây
// ═══════════════════════════════════════════════════════════════
export async function runMoveTick() {
  const today = todayVN();
  const nowMin = nowMinutesVN();

  // Trước khi tick, chặn cứng các assignment đã quá end_time (kể cả khi đang layover)
  try {
    const active = await DutyAssignment.findAll({
      where: {
        date: today,
        status: { [Op.in]: ["scheduled", "in_progress"] },
      },
    });
    for (const a of active) {
      if (isShiftExpired(nowMin, timeToMinutes(a.end_time))) {
        const liveId = running.get(a.id) ?? null;
        await stopAssignmentAndLive(a, liveId);
      }
    }
  } catch (err) {
    console.error("[autoTrack] Lỗi dọn assignment hết ca:", err.message);
  }

  if (running.size === 0) return;

  try {
    await routeClient.tickLiveVehicles();
  } catch (err) {
    console.error("[autoTrack] Tick lỗi:", err.message);
  }
}

// ═══════════════════════════════════════════════════════════════
// RECOVER — lúc khởi động
// ═══════════════════════════════════════════════════════════════
export async function recoverRunningState() {
  const today = todayVN();
  const nowMin = nowMinutesVN();

  const active = await DutyAssignment.findAll({
    where: { date: today, status: "in_progress" },
  });

  for (const a of active) {
    const endMin = timeToMinutes(a.end_time);

    if (nowMin < endMin) {
      try {
        const live = await routeClient.findLiveByAssignment(a.id);
        if (live?.id) {
          running.set(a.id, live.id);
          console.log(
            `[autoTrack] Recover assignment ${a.id} → live ${live.id}`,
          );
        } else {
          // Không có live trong DB -> không đưa vào map để cron spawn lại
          running.delete(a.id);
          console.warn(
            `[autoTrack] Assignment ${a.id} in_progress nhưng chưa có live vehicle`,
          );
        }
      } catch (err) {
        running.delete(a.id);
        console.warn(`[autoTrack] Recover ${a.id} lỗi:`, err.message);
      }
    } else {
      await stopAssignmentAndLive(a, running.get(a.id) ?? null);
    }
  }
}

export function getRuntimeState() {
  return { running: Array.from(running.entries()) };
}
