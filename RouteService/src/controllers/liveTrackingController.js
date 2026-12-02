import * as liveTrackingService from "../services/liveTrackingService.js";

export async function spawn(req, res) {
  try {
    const { route_id, vehicle_id, assignment_id, start_time, end_time } =
      req.body;
    const result = await liveTrackingService.spawnVehicle(
      route_id,
      vehicle_id,
      {
        assignment_id,
        start_time,
        end_time,
      },
    );
    if (!result)
      return res.status(404).json({ error: "Không tìm thấy pattern." });
    res.status(201).json({ data: result });
  } catch (err) {
    console.error("[liveTrackingController.spawn]", err);
    res.status(500).json({ error: err.message });
  }
}

export async function tick(req, res) {
  try {
    await liveTrackingService.tickLiveVehicles();
    res.json({ ok: true, timestamp: new Date().toISOString() });
  } catch (err) {
    console.error("[liveTrackingController.tick]", err);
    res.status(500).json({ error: err.message });
  }
}

export async function stop(req, res) {
  try {
    const result = await liveTrackingService.stopVehicle(req.params.id);
    res.json({ data: result });
  } catch (err) {
    console.error("[liveTrackingController.stop]", err);
    res.status(err.status || 500).json({ error: err.message || "Lỗi server." });
  }
}

export async function list(req, res) {
  try {
    const data = await liveTrackingService.listRunning({
      route_id: req.query.route_id,
    });
    res.json({ data });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
}

export async function findByAssignment(req, res) {
  try {
    const data = await liveTrackingService.findByAssignment(
      req.params.assignmentId,
    );
    res.json({ data });
  } catch (err) {
    res.status(err.status || 500).json({ error: err.message });
  }
}
