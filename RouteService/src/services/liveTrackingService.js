import LiveVehiclePosition from "../models/liveVehiclePositionModel.js";
import TripPattern from "../models/tripPatternModel.js";
import Shape from "../models/shapeModel.js";
import { literal } from "sequelize";

// ═══════════════════════════════════════════════════════════════
// Hằng số cấu hình tập trung
// ═══════════════════════════════════════════════════════════════
export const LAYOVER_MINUTES = 30; // đổi sang 45 nếu cần
export const LAYOVER_DURATION_MS = LAYOVER_MINUTES * 60 * 1000;
export const SPEED_KMH = 30;
export const TICK_INTERVAL_SEC = 10;
export const METERS_PER_TICK = ((SPEED_KMH * 1000) / 3600) * TICK_INTERVAL_SEC;

// ═══════════════════════════════════════════════════════════════
// Helpers thuần (export để test)
// ═══════════════════════════════════════════════════════════════
export function haversine(lat1, lng1, lat2, lng2) {
  const R = 6371000;
  const toRad = (d) => (d * Math.PI) / 180;
  const dLat = toRad(lat2 - lat1);
  const dLng = toRad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLng / 2) ** 2;
  return 2 * R * Math.asin(Math.sqrt(a));
}

export function getPolylineLength(coords) {
  if (!coords || coords.length < 2) return 0;
  let total = 0;
  for (let i = 0; i < coords.length - 1; i++) {
    total += haversine(
      coords[i][1],
      coords[i][0],
      coords[i + 1][1],
      coords[i + 1][0],
    );
  }
  return total;
}

export function moveAlongPolyline(
  coords,
  currentIndex,
  segmentProgress,
  metersToMove,
) {
  let remaining = metersToMove + (segmentProgress || 0);
  let idx = currentIndex;

  while (idx < coords.length - 1) {
    const current = coords[idx];
    const next = coords[idx + 1];
    const dist = haversine(current[1], current[0], next[1], next[0]);

    if (dist > remaining) {
      const ratio = remaining / dist;
      const newLat = current[1] + (next[1] - current[1]) * ratio;
      const newLng = current[0] + (next[0] - current[0]) * ratio;
      const bearing =
        Math.atan2(next[0] - current[0], next[1] - current[1]) *
        (180 / Math.PI);
      return {
        lat: newLat,
        lng: newLng,
        bearing,
        nextIndex: idx,
        segmentProgress: remaining,
        finished: false,
      };
    }

    remaining -= dist;
    idx++;
  }

  const lastIdx = coords.length - 1;
  return {
    lat: coords[lastIdx][1],
    lng: coords[lastIdx][0],
    bearing: 0,
    nextIndex: lastIdx,
    segmentProgress: 0,
    finished: true,
  };
}

/**
 * Hàm thuần mô phỏng trạng thái xe sau `elapsedSec` kể từ đầu ca.
 * Dùng cho spawn/recover giữa ca và cho unit test.
 */
export function computeStateFromElapsed({
  elapsedSec,
  startPatternId,
  patterns, // { 0: { patternId, coords }, 1: { patternId, coords } } | có thể thiếu chiều 1
  speedKmh = SPEED_KMH,
  layoverDurationMs = LAYOVER_DURATION_MS,
  nowMs = Date.now(),
}) {
  const speedMps = (speedKmh * 1000) / 3600;
  const layoverSec = layoverDurationMs / 1000;
  let remSec = Math.max(0, elapsedSec);

  let currentDir = 0;
  let currentPatternId = startPatternId ?? patterns?.[0]?.patternId ?? null;
  let coords = patterns?.[0]?.coords ?? null;

  if (!coords || coords.length < 2) {
    return {
      status: "finished",
      current_index: 0,
      segment_progress: 0,
      latitude: null,
      longitude: null,
      bearing: 0,
      pattern_id: currentPatternId,
      reason: "Shape chiều đi không hợp lệ",
    };
  }

  // Giới hạn vòng lặp an toàn
  for (let guard = 0; guard < 50; guard++) {
    const totalLen = getPolylineLength(coords);
    const legTimeSec = totalLen / speedMps;

    if (remSec < legTimeSec) {
      const distAlong = remSec * speedMps;
      const pos = moveAlongPolyline(coords, 0, 0, distAlong);
      return {
        status: "running",
        current_index: pos.nextIndex,
        segment_progress: pos.segmentProgress,
        latitude: pos.lat,
        longitude: pos.lng,
        bearing: pos.bearing,
        pattern_id: currentPatternId,
      };
    }

    // Hết lượt hiện tại
    remSec -= legTimeSec;
    const nextDir = currentDir === 0 ? 1 : 0;
    const opp = patterns?.[nextDir];

    // Thiếu pattern hoặc shape chiều ngược -> dừng an toàn tại cuối shape hiện tại
    if (!opp || !opp.coords || opp.coords.length < 2) {
      const last = coords[coords.length - 1];
      return {
        status: "finished",
        current_index: coords.length - 1,
        segment_progress: 0,
        latitude: last[1],
        longitude: last[0],
        bearing: 0,
        pattern_id: currentPatternId,
        reason: `Thiếu TripPattern/Shape chiều ${nextDir}`,
      };
    }

    // Vào layover
    if (remSec < layoverSec) {
      const layoverStartMs = nowMs - remSec * 1000;
      const last = coords[coords.length - 1];
      return {
        status: "running",
        current_index: -1,
        segment_progress: layoverStartMs,
        latitude: last[1],
        longitude: last[0],
        bearing: 0,
        pattern_id: currentPatternId, // giữ pattern vừa chạy xong
      };
    }

    // Hết layover -> sang chiều ngược lại
    remSec -= layoverSec;
    currentDir = nextDir;
    currentPatternId = opp.patternId;
    coords = opp.coords;
  }

  // Fallback an toàn
  const last = coords[coords.length - 1];
  return {
    status: "finished",
    current_index: coords.length - 1,
    segment_progress: 0,
    latitude: last[1],
    longitude: last[0],
    bearing: 0,
    pattern_id: currentPatternId,
  };
}

function computeElapsedSec(startTime) {
  if (!startTime) return 0;
  let startMs;
  if (startTime instanceof Date) {
    startMs = startTime.getTime();
  } else {
    const [h, m, s = 0] = String(startTime).split(":").map(Number);
    const now = new Date();
    const start = new Date(now);
    start.setHours(h, m, s, 0);
    startMs = start.getTime();
  }
  return Math.max(0, (Date.now() - startMs) / 1000);
}

async function getShapeCoords(shapeId) {
  if (!shapeId) return null;
  const points = await Shape.findAll({
    where: { shape_id: shapeId },
    order: [["shape_pt_sequence", "ASC"]],
    attributes: [
      "shape_pt_sequence",
      [literal(`ST_X(geom)`), "lng"],
      [literal(`ST_Y(geom)`), "lat"],
    ],
  });
  if (points.length < 2) return null;
  return points.map((p) => [
    parseFloat(p.get("lng")),
    parseFloat(p.get("lat")),
  ]);
}

async function loadDirectionPatterns(routeId, coordsCache = new Map()) {
  const result = {};
  const patterns = await TripPattern.findAll({
    where: { route_id: routeId, direction_id: [0, 1] },
  });
  for (const tp of patterns) {
    let coords = coordsCache.get(tp.shape_id);
    if (coords === undefined) {
      coords = await getShapeCoords(tp.shape_id);
      coordsCache.set(tp.shape_id, coords);
    }
    result[tp.direction_id] = {
      patternId: tp.id,
      pattern: tp,
      coords,
    };
  }
  return result;
}

// ═══════════════════════════════════════════════════════════════
// MUTEX tránh tick đồng thời
// ═══════════════════════════════════════════════════════════════
let isTicking = false;
const spawnLocks = new Map();

export async function tickLiveVehicles() {
  if (isTicking) return;
  isTicking = true;

  try {
    const runningVehicles = await LiveVehiclePosition.findAll({
      where: { status: "running" },
    });

    const coordsCache = new Map();
    const nowMs = Date.now();

    for (const v of runningVehicles) {
      try {
        if (v.status !== "running") continue;

        let pattern = v.pattern_id
          ? await TripPattern.findByPk(v.pattern_id)
          : null;

        if (!pattern) {
          // fallback tương thích dữ liệu cũ
          pattern = await TripPattern.findOne({
            where: { route_id: v.route_id, direction_id: 0 },
          });
          if (!pattern) {
            console.warn(
              `[LiveTracking] Không tìm thấy TripPattern cho xe ${v.id} (route ${v.route_id})`,
            );
            await LiveVehiclePosition.update(
              { status: "finished", updated_at: new Date(nowMs) },
              { where: { id: v.id, status: "running" } },
            );
            continue;
          }
          if (!v.pattern_id) {
            await v.update({ pattern_id: pattern.id });
          }
        }

        // ─── Trường hợp đang layover: current_index = -1 ───
        if (v.current_index === -1) {
          const layoverStartMs = Number(v.segment_progress) || 0;
          const elapsedLayoverMs = nowMs - layoverStartMs;

          if (layoverStartMs <= 0 || elapsedLayoverMs < LAYOVER_DURATION_MS) {
            // Vẫn đang chờ quay đầu; nếu dữ liệu layoverStartMs lỗi thì khởi tạo lại
            if (layoverStartMs <= 0) {
              await LiveVehiclePosition.update(
                {
                  segment_progress: nowMs,
                  updated_at: new Date(nowMs),
                },
                { where: { id: v.id, status: "running" } },
              );
            }
            continue;
          }

          // Hết buffer -> chuyển sang chiều ngược lại
          const nextDir = pattern.direction_id === 0 ? 1 : 0;
          const opposite = await TripPattern.findOne({
            where: { route_id: v.route_id, direction_id: nextDir },
          });
          const oppCoords = opposite
            ? await getShapeCoords(opposite.shape_id)
            : null;

          if (!opposite || !oppCoords) {
            console.warn(
              `[LiveTracking] Tuyến ${v.route_id} thiếu TripPattern/Shape chiều ngược (direction_id=${nextDir}). Dừng xe ${v.id} an toàn.`,
            );
            await LiveVehiclePosition.update(
              { status: "finished", updated_at: new Date(nowMs) },
              { where: { id: v.id, status: "running" } },
            );
            continue;
          }

          const startPt = oppCoords[0];
          await LiveVehiclePosition.update(
            {
              pattern_id: opposite.id,
              latitude: startPt[1],
              longitude: startPt[0],
              bearing: 0,
              current_index: 0,
              segment_progress: 0,
              status: "running",
              updated_at: new Date(nowMs),
            },
            { where: { id: v.id, status: "running" } },
          );
          continue;
        }

        // ─── Trường hợp đang chạy bình thường ───
        let coords = coordsCache.get(pattern.shape_id);
        if (coords === undefined) {
          coords = await getShapeCoords(pattern.shape_id);
          coordsCache.set(pattern.shape_id, coords);
        }

        if (!coords) {
          console.warn(
            `[LiveTracking] Shape ${pattern.shape_id} không hợp lệ (<2 điểm) cho xe ${v.id}. Dừng an toàn.`,
          );
          await LiveVehiclePosition.update(
            { status: "finished", updated_at: new Date(nowMs) },
            { where: { id: v.id, status: "running" } },
          );
          continue;
        }

        const newPos = moveAlongPolyline(
          coords,
          v.current_index || 0,
          v.segment_progress || 0,
          METERS_PER_TICK,
        );

        if (!newPos.finished) {
          await LiveVehiclePosition.update(
            {
              latitude: newPos.lat,
              longitude: newPos.lng,
              bearing: newPos.bearing,
              current_index: newPos.nextIndex,
              segment_progress: newPos.segmentProgress,
              status: "running",
              updated_at: new Date(nowMs),
            },
            { where: { id: v.id, status: "running" } },
          );
          continue;
        }

        // Tới cuối shape hiện tại -> kiểm tra chiều ngược để vào layover
        const nextDir = pattern.direction_id === 0 ? 1 : 0;
        const opposite = await TripPattern.findOne({
          where: { route_id: v.route_id, direction_id: nextDir },
        });
        const oppCoords = opposite
          ? await getShapeCoords(opposite.shape_id)
          : null;

        if (!opposite || !oppCoords) {
          console.warn(
            `[LiveTracking] Tuyến ${v.route_id} thiếu TripPattern/Shape chiều ngược (direction_id=${nextDir}). Dừng xe ${v.id} an toàn tại cuối shape.`,
          );
          await LiveVehiclePosition.update(
            {
              latitude: newPos.lat,
              longitude: newPos.lng,
              bearing: 0,
              current_index: coords.length - 1,
              segment_progress: 0,
              status: "finished",
              updated_at: new Date(nowMs),
            },
            { where: { id: v.id, status: "running" } },
          );
          continue;
        }

        // Vào layover (không dùng status='layover')
        await LiveVehiclePosition.update(
          {
            latitude: newPos.lat,
            longitude: newPos.lng,
            bearing: 0,
            current_index: -1,
            segment_progress: nowMs, // lưu thời điểm bắt đầu layover (epoch ms)
            status: "running",
            updated_at: new Date(nowMs),
          },
          { where: { id: v.id, status: "running" } },
        );
      } catch (err) {
        console.error(`[LiveTracking] Lỗi xe ${v.id}:`, err.message);
      }
    }
  } finally {
    isTicking = false;
  }
}

export async function spawnVehicle(routeId, vehicleId = null, extra = {}) {
  const assignmentId = extra.assignment_id ?? null;

  // Serialize theo assignment_id tránh tạo trùng khi gọi đồng thời
  if (assignmentId != null) {
    if (spawnLocks.has(assignmentId)) {
      return await spawnLocks.get(assignmentId);
    }
    const promise = _spawnVehicleInternal(routeId, vehicleId, extra);
    spawnLocks.set(assignmentId, promise);
    try {
      return await promise;
    } finally {
      spawnLocks.delete(assignmentId);
    }
  }
  return await _spawnVehicleInternal(routeId, vehicleId, extra);
}

async function _spawnVehicleInternal(routeId, vehicleId = null, extra = {}) {
  const coordsCache = new Map();
  const patterns = await loadDirectionPatterns(routeId, coordsCache);
  const p0 = patterns[0];

  if (!p0 || !p0.coords) {
    console.log(
      `[spawnVehicle] Không có TripPattern/Shape hợp lệ direction_id=0 cho route ${routeId}`,
    );
    return null;
  }

  if (extra.assignment_id) {
    const existing = await LiveVehiclePosition.findOne({
      where: { assignment_id: extra.assignment_id, status: "running" },
    });
    if (existing) return existing;
  }

  const elapsedSec = computeElapsedSec(extra.start_time);
  const state = computeStateFromElapsed({
    elapsedSec,
    startPatternId: p0.patternId,
    patterns,
    speedKmh: SPEED_KMH,
    layoverDurationMs: LAYOVER_DURATION_MS,
    nowMs: Date.now(),
  });

  if (state.status === "finished" && state.reason) {
    console.warn(
      `[spawnVehicle] Route ${routeId} assignment ${extra.assignment_id ?? "N/A"}: ${state.reason}`,
    );
  }

  return await LiveVehiclePosition.create({
    route_id: routeId,
    vehicle_id: vehicleId || Math.floor(Math.random() * 1000),
    assignment_id: extra.assignment_id ?? null,
    pattern_id: state.pattern_id ?? p0.patternId,
    latitude: state.latitude,
    longitude: state.longitude,
    bearing: state.bearing ?? 0,
    current_index: state.current_index ?? 0,
    segment_progress: state.segment_progress ?? 0,
    status: state.status,
  });
}

export async function stopVehicle(id) {
  const numId = parseInt(id, 10);
  if (!Number.isFinite(numId)) {
    const err = new Error("ID không hợp lệ.");
    err.status = 400;
    throw err;
  }
  const v = await LiveVehiclePosition.findByPk(numId);
  if (!v) {
    const err = new Error("Không tìm thấy xe.");
    err.status = 404;
    throw err;
  }
  await v.update({ status: "finished", updated_at: new Date() });
  return v;
}

export async function listRunning({ route_id } = {}) {
  const where = { status: "running" };
  if (route_id) where.route_id = route_id;
  return LiveVehiclePosition.findAll({ where, order: [["id", "ASC"]] });
}

export async function findByAssignment(assignmentId) {
  return LiveVehiclePosition.findOne({
    where: { assignment_id: assignmentId, status: "running" },
  });
}
