import { Op } from "sequelize";
import DutyAssignment from "../models/dutyAssignmentModel.js";
import * as routeClient from "../utils/routeServiceClient.js";

const running = new Map();

function timeToMinutes(hhmm) {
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

// ═══════════════════════════════════════════════════════════════
// SPAWN / STOP — gọi mỗi 1 phút
// ═══════════════════════════════════════════════════════════════
export async function runSpawnStopTick() {
  const today = todayVN();
  const nowMin = nowMinutesVN();

  const toSpawn = await DutyAssignment.findAll({
    where: {
      date: today,
      status: { [Op.in]: ["scheduled", "in_progress"] },
    },
  });

  for (const a of toSpawn) {
    const startMin = timeToMinutes(a.start_time);
    const endMin = timeToMinutes(a.end_time);

    if (nowMin >= startMin && nowMin < endMin) {
      if (!running.has(a.id)) {
        try {
          const spawned = await routeClient.spawnLiveVehicle({
            route_id: a.route_id,
            vehicle_id: a.vehicle_id,
            assignment_id: a.id,
            start_time: a.start_time,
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

    if (nowMin >= endMin && running.has(a.id)) {
      const liveId = running.get(a.id);
      running.delete(a.id);
      await a.update({ status: "completed" });

      if (liveId) {
        try {
          await routeClient.stopLiveVehicle(liveId);
          console.log(`[autoTrack] Stop assignment ${a.id}`);
        } catch (err) {
          console.error(
            `[autoTrack] Stop lỗi assignment ${a.id}:`,
            err.message,
          );
        }
      } else {
        console.log(
          `[autoTrack] Complete assignment ${a.id} (không có live id)`,
        );
      }
    }
  }
}

// ═══════════════════════════════════════════════════════════════
// MOVE — gọi mỗi 10 giây
// ═══════════════════════════════════════════════════════════════
export async function runMoveTick() {
  if (running.size === 0) return;

  try {
    await routeClient.tickLiveVehicles();
  } catch (err) {
    console.error("[autoTrack] Tick lỗi:", err.message);
  }
}

// ═══════════════════════════════════════════════════════════════
// RECOVER — gọi lúc khởi động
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
        running.set(a.id, live?.id ?? null);
        console.log(
          `[autoTrack] Recover assignment ${a.id} → live ${live?.id ?? "null"}`,
        );
      } catch (err) {
        running.set(a.id, null);
        console.warn(`[autoTrack] Recover ${a.id} lỗi:`, err.message);
      }
    } else {
      await a.update({ status: "completed" });
    }
  }
}

export function getRuntimeState() {
  return { running: Array.from(running.entries()) };
}
