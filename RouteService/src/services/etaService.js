import LiveVehiclePosition from "../models/liveVehiclePositionModel.js";
import StopTimePattern from "../models/stopTimePatternModel.js";
import Stop from "../models/stopModel.js";
import Shape from "../models/shapeModel.js";
import { literal } from "sequelize";
import { haversine, getPolylineLength } from "./liveTrackingService.js";

const MIN_SCHEDULED_OFFSET_SEC = 60;
const MIN_ELAPSED_SEC = 60;
const MAX_DELAY_FACTOR = 2.5;
const MIN_DELAY_FACTOR = 0.5;
const LOW_CONFIDENCE_DELAY_FACTOR = 2.0;
const MEDIUM_CONFIDENCE_FAST_FACTOR = 0.7;

function _buildStartTimestamp(date, timeStr) {
  if (!date || !timeStr) return new Date(NaN);
  const parts = String(timeStr).split(":").map(Number);
  const [h, m, s] = [parts[0] || 0, parts[1] || 0, parts[2] || 0];
  const iso =
    `${date}T${String(h).padStart(2, "0")}:` +
    `${String(m).padStart(2, "0")}:` +
    `${String(s).padStart(2, "0")}+07:00`;
  return new Date(iso);
}

function _resolveConfidence(delayFactor, isFallback) {
  if (isFallback) return "medium";
  if (delayFactor >= LOW_CONFIDENCE_DELAY_FACTOR) return "low";
  if (delayFactor <= MEDIUM_CONFIDENCE_FAST_FACTOR) return "medium";
  return "high";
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

async function _getShapeCoordsById(shapeId) {
  if (!shapeId) return [];
  const points = await Shape.findAll({
    where: { shape_id: shapeId },
    order: [["shape_pt_sequence", "ASC"]],
    attributes: [
      "shape_pt_sequence",
      [literal(`ST_X(geom)`), "lng"],
      [literal(`ST_Y(geom)`), "lat"],
    ],
  });
  return points.map((p) => [
    parseFloat(p.get("lng")),
    parseFloat(p.get("lat")),
  ]);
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

  // Nếu đang layover (current_index = -1) -> không tính theo chiều ngược, trả trạng thái chờ
  if (position.current_index === -1) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Xe đang chờ quay đầu lượt tiếp theo",
    );
  }

  const patternId = position.pattern_id;
  if (!patternId) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Không xác định được mẫu chuyến",
    );
  }

  const stopTimes = await StopTimePattern.findAll({
    where: { trip_pattern_id: patternId },
    order: [["stop_sequence", "ASC"]],
    include: [
      {
        model: Stop,
        as: "stop",
        required: false,
        attributes: ["id", "stop_id", "stop_name", "geom"],
      },
    ],
  });
  if (!stopTimes.length) return null;

  const targetStop = stopTimes.find((st) => st.stop_id === stopId);
  if (!targetStop) return null;

  // Tính khoảng cách xe đã đi trên shape hiện tại (từ current_index + segment_progress)
  const pattern = await StopTimePattern.sequelize.query(
    `SELECT tp.shape_id FROM trip_patterns tp WHERE tp.id = :pid LIMIT 1`,
    {
      replacements: { pid: patternId },
      type: StopTimePattern.sequelize.QueryTypes.SELECT,
    },
  );
  const shapeId = pattern?.[0]?.shape_id;
  const coords = await _getShapeCoordsById(shapeId);
  if (coords.length < 2) {
    return _errResult(
      position,
      assignmentId,
      vehicleCode,
      "Shape hiện tại không hợp lệ",
    );
  }

  const curIdx = Math.max(
    0,
    Math.min(position.current_index ?? 0, coords.length - 1),
  );
  let distAlong = position.segment_progress || 0;
  for (let i = 0; i < curIdx; i++) {
    distAlong += haversine(
      coords[i][1],
      coords[i][0],
      coords[i + 1][1],
      coords[i + 1][0],
    );
  }
  const totalLen = getPolylineLength(coords);
  const totalDurationSec =
    stopTimes[stopTimes.length - 1].arrival_offset_seconds ?? 0;

  const currentOffsetSec =
    totalLen > 0 ? (distAlong / totalLen) * totalDurationSec : 0;
  const targetOffsetSec = targetStop.arrival_offset_seconds ?? 0;

  if (targetOffsetSec <= currentOffsetSec) {
    return _errResult(position, assignmentId, vehicleCode, "Xe đã qua trạm");
  }

  const remainingScheduledSec = targetOffsetSec - currentOffsetSec;

  const startTs = _buildStartTimestamp(date, startTime);
  if (isNaN(startTs.getTime())) {
    return _scheduleResult(
      position,
      assignmentId,
      vehicleCode,
      remainingScheduledSec,
      "medium",
      "Không parse được start_time — dùng lịch trình thuần",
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
      "Phân công chưa bắt đầu — dùng lịch trình thuần",
    );
  }

  if (endTime) {
    const endTs = _buildStartTimestamp(date, endTime);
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
    currentOffsetSec < MIN_SCHEDULED_OFFSET_SEC ||
    elapsedSec < MIN_ELAPSED_SEC
  ) {
    delayFactor = 1.0;
    confidence = "medium";
    reason = "Xe mới xuất bến — dùng lịch trình thuần";
  } else {
    const rawFactor = elapsedSec / currentOffsetSec;
    delayFactor = Math.min(
      MAX_DELAY_FACTOR,
      Math.max(MIN_DELAY_FACTOR, rawFactor),
    );
    confidence = _resolveConfidence(delayFactor, false);
    if (delayFactor >= LOW_CONFIDENCE_DELAY_FACTOR) {
      reason = "Xe đang chậm hơn lịch trình đáng kể";
    } else if (rawFactor <= MIN_DELAY_FACTOR) {
      reason = "Xe đi nhanh hơn lịch trình bất thường — có thể do mô phỏng";
    }
  }

  const etaSec = Math.max(0, remainingScheduledSec * delayFactor);
  const etaMinutes = Math.round((etaSec / 60) * 10) / 10;

  return {
    vehicle_id: position.vehicle_id,
    vehicle_code: vehicleCode,
    assignment_id: assignmentId,
    pattern_id: patternId,
    eta_minutes: etaMinutes,
    eta_at: new Date(nowMs + etaSec * 1000).toISOString(),
    remaining_scheduled_sec: Math.round(remainingScheduledSec),
    current_scheduled_offset_sec: Math.round(currentOffsetSec),
    target_scheduled_offset_sec: Math.round(targetOffsetSec),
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

  const stopTimes = await StopTimePattern.findAll({
    where: { trip_pattern_id: position.pattern_id },
    order: [["stop_sequence", "ASC"]],
    include: [
      {
        model: Stop,
        as: "stop",
        required: false,
        attributes: ["id", "stop_id", "stop_name"],
      },
    ],
  });

  if (position.current_index === -1) {
    // Đang layover ở cuối shape hiện tại
    return [];
  }

  // Vì current_index là index trên shape (không phải stop_times),
  // xác định stop kế tiếp dựa trên tiến trình tương đối.
  const pattern = await StopTimePattern.sequelize.query(
    `SELECT tp.shape_id FROM trip_patterns tp WHERE tp.id = :pid LIMIT 1`,
    {
      replacements: { pid: position.pattern_id },
      type: StopTimePattern.sequelize.QueryTypes.SELECT,
    },
  );
  const coords = await _getShapeCoordsById(pattern?.[0]?.shape_id);
  if (coords.length < 2) return [];

  const curIdx = Math.max(
    0,
    Math.min(position.current_index ?? 0, coords.length - 1),
  );
  let distAlong = position.segment_progress || 0;
  for (let i = 0; i < curIdx; i++) {
    distAlong += haversine(
      coords[i][1],
      coords[i][0],
      coords[i + 1][1],
      coords[i + 1][0],
    );
  }
  const totalLen = getPolylineLength(coords);
  const totalDur = stopTimes[stopTimes.length - 1]?.arrival_offset_seconds ?? 0;
  const currentOffsetSec = totalLen > 0 ? (distAlong / totalLen) * totalDur : 0;

  const remaining = stopTimes
    .filter((st) => (st.arrival_offset_seconds ?? 0) > currentOffsetSec)
    .slice(0, limit);

  return remaining.map((st) => ({
    stop_id: st.stop_id,
    stop_code: st.stop?.stop_id || "",
    stop_name: st.stop?.stop_name || "",
    stop_sequence: st.stop_sequence,
    arrival_offset_seconds: st.arrival_offset_seconds,
  }));
}
