import LiveVehiclePosition from "../models/liveVehiclePositionModel.js";
import TripPattern from "../models/tripPatternModel.js";
import Shape from "../models/shapeModel.js";
import { literal } from "sequelize";

function computeElapsedMeters(startTime, speedKmh = 30) {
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

  const elapsedSec = Math.max(0, (Date.now() - startMs) / 1000);
  return ((speedKmh * 1000) / 3600) * elapsedSec;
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

function haversine(lat1, lng1, lat2, lng2) {
  const R = 6371000;
  const toRad = (d) => (d * Math.PI) / 180;
  const dLat = toRad(lat2 - lat1);
  const dLng = toRad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLng / 2) ** 2;
  return 2 * R * Math.asin(Math.sqrt(a));
}

function moveAlongPolyline(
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

export async function tickLiveVehicles() {
  const runningVehicles = await LiveVehiclePosition.findAll({
    where: { status: "running" },
  });

  const SPEED_KMH = 30;
  const METERS_PER_TICK = ((SPEED_KMH * 1000) / 3600) * 10;

  const coordsCache = new Map();

  for (const v of runningVehicles) {
    try {
      const pattern = await TripPattern.findOne({
        where: { route_id: v.route_id, direction_id: 0 },
      });
      if (!pattern?.shape_id) continue;

      let coords = coordsCache.get(pattern.shape_id);
      if (!coords) {
        coords = await getShapeCoords(pattern.shape_id);
        if (!coords) continue;
        coordsCache.set(pattern.shape_id, coords);
      }

      const newPos = moveAlongPolyline(
        coords,
        v.current_index || 0,
        v.segment_progress || 0,
        METERS_PER_TICK,
      );

      if (newPos.finished) {
        await v.update({
          latitude: newPos.lat,
          longitude: newPos.lng,
          bearing: newPos.bearing,
          current_index: newPos.nextIndex,
          segment_progress: newPos.segmentProgress,
          updated_at: new Date(),
        });
      } else {
        await v.update({
          latitude: newPos.lat,
          longitude: newPos.lng,
          bearing: newPos.bearing,
          current_index: newPos.nextIndex,
          segment_progress: newPos.segmentProgress,
          updated_at: new Date(),
        });
      }
    } catch (err) {
      console.error(`[LiveTracking] Lỗi xe ${v.id}:`, err.message);
    }
  }
}

export async function spawnVehicle(routeId, vehicleId = null, extra = {}) {
  const pattern = await TripPattern.findOne({
    where: { route_id: routeId, direction_id: 0 },
  });
  if (!pattern) {
    console.log(`[spawnVehicle] Không có TripPattern cho route ${routeId}`);
    return null;
  }

  const coords = await getShapeCoords(pattern.shape_id);
  if (!coords) {
    console.log(
      `[spawnVehicle] Shape ${pattern.shape_id} không đủ điểm (cần >=2)`,
    );
    return null;
  }

  if (extra.assignment_id) {
    const existing = await LiveVehiclePosition.findOne({
      where: { assignment_id: extra.assignment_id, status: "running" },
    });
    if (existing) return existing;
  }

  const elapsedMeters = computeElapsedMeters(extra.start_time);

  let initialPos;
  if (elapsedMeters > 0) {
    initialPos = moveAlongPolyline(coords, 0, 0, elapsedMeters);
  } else {
    const [lng, lat] = coords[0];
    initialPos = {
      lat,
      lng,
      bearing: 0,
      nextIndex: 0,
      segmentProgress: 0,
      finished: false,
    };
  }

  const status = initialPos.finished ? "finished" : "running";

  return await LiveVehiclePosition.create({
    route_id: routeId,
    vehicle_id: vehicleId || Math.floor(Math.random() * 1000),
    assignment_id: extra.assignment_id ?? null,
    latitude: initialPos.lat,
    longitude: initialPos.lng,
    bearing: initialPos.bearing,
    current_index: initialPos.nextIndex,
    segment_progress: initialPos.segmentProgress,
    status,
  });
}

export async function stopVehicle(id) {
  const numId = parseInt(id);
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
