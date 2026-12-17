import LiveVehiclePosition from "../models/liveVehiclePositionModel.js";
import TripPattern from "../models/tripPatternModel.js";
import { sequelize } from "../config/database.js";

const MIN_ELAPSED_SEC = 60;
const MIN_SCHEDULED_OFFSET_SEC = 60;
const MAX_DELAY_FACTOR = 2.5;
const MIN_DELAY_FACTOR = 0.5;

const shapeLineCache = new Map();
const stopDistCache = new Map();
const CACHE_TTL_MS = 300_000;

async function _getShapeLine(shapeId) {
  const cached = shapeLineCache.get(shapeId);
  if (cached && Date.now() - cached.at < CACHE_TTL_MS) return cached;

  const [rows] = await sequelize.query(
    `SELECT ST_AsEWKB(ST_MakeLine(geom ORDER BY shape_pt_sequence)) AS ewkb,
            ST_Length(ST_MakeLine(geom ORDER BY shape_pt_sequence)::geography) AS length
     FROM shapes
     WHERE shape_id = :shape_id`,
    { replacements: { shape_id: shapeId } },
  );

  const row = rows[0];
  if (!row || !row.ewkb) return null;

  const data = {
    ewkb: row.ewkb,
    length: parseFloat(row.length),
    at: Date.now(),
  };
  shapeLineCache.set(shapeId, data);
  return data;
}

async function _getDistanceAlong(shapeId, lng, lat) {
  const shapeLine = await _getShapeLine(shapeId);
  if (!shapeLine) return null;

  const [rows] = await sequelize.query(
    `SELECT ST_LineLocatePoint(
              ST_GeomFromEWKB(:ewkb),
              ST_SetSRID(ST_MakePoint(:lng, :lat), 4326)
            ) AS fraction`,
    { replacements: { ewkb: shapeLine.ewkb, lng, lat } },
  );

  if (!rows[0] || rows[0].fraction === null) return null;
  const fraction = parseFloat(rows[0].fraction);
  return {
    distance_along: fraction * shapeLine.length,
    total_length: shapeLine.length,
  };
}

async function _getStopDistances(patternId, shapeId) {
  const cacheKey = `${patternId}:${shapeId}`;
  const cached = stopDistCache.get(cacheKey);
  if (cached && Date.now() - cached.at < CACHE_TTL_MS) return cached.stops;

  const shapeLine = await _getShapeLine(shapeId);
  if (!shapeLine) return null;

  const [rows] = await sequelize.query(
    `WITH line AS (
       SELECT ST_GeomFromEWKB(:ewkb) AS geom
     )
     SELECT
       stp.stop_id,
       stp.stop_sequence,
       stp.arrival_offset_seconds,
       s.stop_name,
       s.stop_id AS stop_code,
       ST_LineLocatePoint(line.geom, s.geom) * :length AS distance_along
     FROM stop_time_patterns stp
     JOIN stops s ON s.id = stp.stop_id
     CROSS JOIN line
     WHERE stp.trip_pattern_id = :pattern_id
     ORDER BY stp.stop_sequence`,
    {
      replacements: {
        ewkb: shapeLine.ewkb,
        length: shapeLine.length,
        pattern_id: patternId,
      },
    },
  );

  const stops = rows.map((r) => ({
    stop_id: r.stop_id,
    stop_code: r.stop_code,
    stop_name: r.stop_name,
    stop_sequence: r.stop_sequence,
    arrival_offset_seconds: r.arrival_offset_seconds,
    distance_along: parseFloat(r.distance_along),
  }));

  stopDistCache.set(cacheKey, { stops, at: Date.now() });
  return stops;
}

export async function computeETA({
  assignmentId,
  stopId,
  startTime,
  endTime,
  date,
  vehicleCode = null,
}) {
  const position = await LiveVehiclePosition.findOne({
    where: { assignment_id: assignmentId },
    order: [["updated_at", "DESC"]],
  });
  if (!position) return null;

  if (!position.pattern_id) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Không xác định được mẫu chuyến của xe",
    );
  }

  const pattern = await TripPattern.findByPk(position.pattern_id);
  if (!pattern || !pattern.shape_id) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Mẫu chuyến không có shape hợp lệ",
    );
  }

  const posDist = await _getDistanceAlong(
    pattern.shape_id,
    position.longitude,
    position.latitude,
  );
  if (!posDist) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Không xác định được vị trí xe trên lộ trình",
    );
  }

  const stops = await _getStopDistances(position.pattern_id, pattern.shape_id);
  if (!stops || stops.length === 0) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Mẫu chuyến không có danh sách trạm",
    );
  }

  const targetIdx = stops.findIndex((st) => st.stop_id === stopId);
  if (targetIdx < 0) return null;

  const targetStop = stops[targetIdx];

  if (targetStop.distance_along < posDist.distance_along) {
    return _errResult(position, assignmentId, vehicleCode, "Xe đã qua trạm");
  }

  let currentIdx = -1;
  for (let i = 0; i < stops.length; i++) {
    if (stops[i].distance_along <= posDist.distance_along) currentIdx = i;
    else break;
  }

  let currentScheduledOffsetSec = 0;
  let remainingScheduledSec;

  if (currentIdx === -1) {
    currentScheduledOffsetSec = 0;
    remainingScheduledSec = targetStop.arrival_offset_seconds;
  } else {
    const currentStop = stops[currentIdx];
    const nextStop = stops[currentIdx + 1];

    if (!nextStop) {
      currentScheduledOffsetSec = currentStop.arrival_offset_seconds;
    } else {
      const segLen = nextStop.distance_along - currentStop.distance_along;
      const progress =
        segLen > 0
          ? (posDist.distance_along - currentStop.distance_along) / segLen
          : 0;
      currentScheduledOffsetSec =
        currentStop.arrival_offset_seconds +
        progress *
          (nextStop.arrival_offset_seconds -
            currentStop.arrival_offset_seconds);
    }
    remainingScheduledSec = Math.max(
      0,
      targetStop.arrival_offset_seconds - currentScheduledOffsetSec,
    );
  }

  return _computeFinalETA({
    position,
    assignmentId,
    vehicleCode,
    targetStop,
    currentScheduledOffsetSec,
    remainingScheduledSec,
    startTime,
    endTime,
    date,
  });
}

function _computeFinalETA({
  position,
  assignmentId,
  vehicleCode,
  targetStop,
  currentScheduledOffsetSec,
  remainingScheduledSec,
  startTime,
  endTime,
  date,
}) {
  const startTs = _parseDateTime(date, startTime);
  if (isNaN(startTs.getTime())) {
    return _scheduleResult(
      position,
      assignmentId,
      vehicleCode,
      remainingScheduledSec,
      "medium",
      "Không parse được start_time",
    );
  }

  const nowMs = Date.now();
  const elapsedSec = (nowMs - startTs.getTime()) / 1000;

  if (elapsedSec < 0) {
    return _scheduleResult(
      position,
      assignmentId,
      vehicleCode,
      remainingScheduledSec,
      "medium",
      "Phân công chưa bắt đầu",
    );
  }

  if (endTime) {
    const endTs = _parseDateTime(date, endTime);
    if (!isNaN(endTs.getTime()) && nowMs > endTs.getTime()) {
      return _errResult(
        position,
        assignmentId,
        vehicleCode,
        "Phân công đã kết thúc",
      );
    }
  }

  let delayFactor = 1.0;
  let confidence = "high";
  let reason = null;

  if (
    currentScheduledOffsetSec < MIN_SCHEDULED_OFFSET_SEC ||
    elapsedSec < MIN_ELAPSED_SEC
  ) {
    delayFactor = 1.0;
    confidence = "medium";
    reason = "Xe mới xuất bến — dùng lịch trình thuần";
  } else {
    const rawFactor = elapsedSec / currentScheduledOffsetSec;
    delayFactor = Math.min(
      MAX_DELAY_FACTOR,
      Math.max(MIN_DELAY_FACTOR, rawFactor),
    );
    if (delayFactor >= 2.0) {
      confidence = "low";
      reason = "Xe đang chậm hơn lịch trình đáng kể";
    } else if (delayFactor <= 0.7) {
      confidence = "medium";
      reason = "Xe đi nhanh hơn lịch trình bất thường";
    }
  }

  const etaSec = Math.max(0, remainingScheduledSec * delayFactor);
  const etaMinutes = Math.round((etaSec / 60) * 10) / 10;

  return {
    vehicle_id: position.vehicle_id,
    vehicle_code: vehicleCode,
    assignment_id: assignmentId,
    pattern_id: position.pattern_id,
    eta_minutes: etaMinutes,
    eta_at: new Date(nowMs + etaSec * 1000).toISOString(),
    remaining_scheduled_sec: Math.round(remainingScheduledSec),
    current_scheduled_offset_sec: Math.round(currentScheduledOffsetSec),
    target_scheduled_offset_sec: Math.round(targetStop.arrival_offset_seconds),
    delay_factor: Math.round(delayFactor * 100) / 100,
    confidence,
    reason,
  };
}

export async function getRemainingStops({ assignmentId, limit = 5 }) {
  const position = await LiveVehiclePosition.findOne({
    where: { assignment_id: assignmentId },
    order: [["updated_at", "DESC"]],
  });
  if (!position || !position.pattern_id) return [];

  const pattern = await TripPattern.findByPk(position.pattern_id);
  if (!pattern || !pattern.shape_id) return [];

  const posDist = await _getDistanceAlong(
    pattern.shape_id,
    position.longitude,
    position.latitude,
  );
  if (!posDist) return [];

  const stops = await _getStopDistances(position.pattern_id, pattern.shape_id);
  if (!stops) return [];

  return stops
    .filter((st) => st.distance_along > posDist.distance_along)
    .slice(0, limit)
    .map((st) => ({
      stop_id: st.stop_id,
      stop_code: st.stop_code,
      stop_name: st.stop_name,
      stop_sequence: st.stop_sequence,
      arrival_offset_seconds: st.arrival_offset_seconds,
    }));
}

function _parseDateTime(date, timeStr) {
  if (!date || !timeStr) return new Date(NaN);
  const parts = String(timeStr).split(":").map(Number);
  const [h, m, s] = [parts[0] || 0, parts[1] || 0, parts[2] || 0];
  const iso =
    `${date}T${String(h).padStart(2, "0")}:` +
    `${String(m).padStart(2, "0")}:` +
    `${String(s).padStart(2, "0")}+07:00`;
  return new Date(iso);
}

function _errResult(position, assignmentId, vehicleCode, reason) {
  return {
    vehicle_id: position.vehicle_id,
    vehicle_code: vehicleCode,
    assignment_id: assignmentId,
    pattern_id: position.pattern_id ?? null,
    eta_minutes: null,
    eta_at: null,
    confidence: "low",
    reason,
  };
}

function _scheduleResult(
  position,
  assignmentId,
  vehicleCode,
  remainSec,
  conf,
  reason,
) {
  return {
    vehicle_id: position.vehicle_id,
    vehicle_code: vehicleCode,
    assignment_id: assignmentId,
    pattern_id: position.pattern_id ?? null,
    eta_minutes: Math.round((remainSec / 60) * 10) / 10,
    eta_at: new Date(Date.now() + remainSec * 1000).toISOString(),
    remaining_scheduled_sec: Math.round(remainSec),
    confidence: conf,
    reason,
  };
}

export function invalidateCache() {
  shapeLineCache.clear();
  stopDistCache.clear();
}

export async function getFirstStopOfRoute({ routeId, direction = 0 }) {
  const pattern = await TripPattern.findOne({
    where: { route_id: routeId, direction_id: direction },
  });
  if (!pattern) return [];

  const stops = await _getStopDistances(pattern.id, pattern.shape_id);
  if (!stops || stops.length === 0) return [];

  const first = stops[0];
  return [
    {
      stop_id: first.stop_id,
      stop_code: first.stop_code,
      stop_name: first.stop_name,
      stop_sequence: first.stop_sequence,
      arrival_offset_seconds: first.arrival_offset_seconds,
    },
  ];
}
