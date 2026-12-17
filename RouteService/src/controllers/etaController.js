import * as etaService from "../services/etaService.js";
import * as fleetClient from "../utils/fleetServiceClient.js";
import LiveVehiclePosition from "../models/liveVehiclePositionModel.js";

function handleError(res, err, ctx = "") {
  console.error(`[etaController${ctx ? "." + ctx : ""}]`, err);
  res.status(err.status || 500).json({ error: err.message || "Lỗi server." });
}

export async function etaForStop(req, res) {
  try {
    const { routeId } = req.params;
    const { stopId } = req.query;

    if (!stopId) {
      return res.status(400).json({ error: "Thiếu tham số stopId." });
    }
    const stopIdNum = parseInt(stopId, 10);
    if (isNaN(stopIdNum)) {
      return res
        .status(400)
        .json({ error: "stopId phải là số nguyên (stops.id)." });
    }

    const positions = await LiveVehiclePosition.findAll({
      where: { route_id: Number(routeId) },
    });

    if (!positions.length) {
      return res.json({
        route_id: Number(routeId),
        stop_id: stopIdNum,
        vehicles: [],
        generated_at: new Date().toISOString(),
      });
    }

    const results = [];
    const errors = [];

    for (const pos of positions) {
      try {
        const ctx = await fleetClient.getAssignmentContext(pos.assignment_id);
        const eta = await etaService.computeETA({
          assignmentId: pos.assignment_id,
          stopId: stopIdNum,
          startTime: ctx.start_time,
          endTime: ctx.end_time,
          date: ctx.date,
          vehicleCode: ctx.vehicle_code,
        });
        if (eta) results.push(eta);
      } catch (err) {
        errors.push({
          assignment_id: pos.assignment_id,
          error: err.message,
        });
      }
    }

    if (results.length === 0 && errors.length === positions.length) {
      return res.status(503).json({
        error: "Không thể lấy thông tin phân công từ FleetService.",
        warnings: errors,
      });
    }

    results.sort((a, b) => {
      if (a.eta_minutes === null && b.eta_minutes === null) return 0;
      if (a.eta_minutes === null) return 1;
      if (b.eta_minutes === null) return -1;
      return a.eta_minutes - b.eta_minutes;
    });

    res.json({
      route_id: Number(routeId),
      stop_id: stopIdNum,
      vehicles: results,
      warnings: errors.length > 0 ? errors : undefined,
      generated_at: new Date().toISOString(),
    });
  } catch (err) {
    handleError(res, err, "etaForStop");
  }
}

export async function etaForAllStops(req, res) {
  try {
    const { routeId } = req.params;
    const { limit = 1 } = req.query;

    const positions = await LiveVehiclePosition.findAll({
      where: { route_id: Number(routeId) },
    });

    let stops = [];

    if (positions.length > 0) {
      stops = await etaService.getRemainingStops({
        assignmentId: positions[0].assignment_id,
        limit: Number(limit),
      });
    } else {
      stops = await etaService.getFirstStopOfRoute({
        routeId: Number(routeId),
      });
    }

    const enriched = [];
    for (const stop of stops) {
      const vehicles = [];
      for (const pos of positions) {
        try {
          const ctx = await fleetClient.getAssignmentContext(pos.assignment_id);
          const eta = await etaService.computeETA({
            assignmentId: pos.assignment_id,
            stopId: stop.stop_id,
            startTime: ctx.start_time,
            endTime: ctx.end_time,
            date: ctx.date,
            vehicleCode: ctx.vehicle_code,
          });
          if (eta && eta.eta_minutes !== null) vehicles.push(eta);
        } catch (_) {}
      }
      vehicles.sort((a, b) => a.eta_minutes - b.eta_minutes);
      enriched.push({
        stop_id: stop.stop_id,
        stop_code: stop.stop_code,
        stop_name: stop.stop_name,
        stop_sequence: stop.stop_sequence,
        next_vehicle: vehicles[0] || null,
      });
    }

    res.json({
      route_id: Number(routeId),
      has_active_vehicle: positions.length > 0,
      stops: enriched,
      generated_at: new Date().toISOString(),
    });
  } catch (err) {
    handleError(res, err, "etaForAllStops");
  }
}
