import axios from "axios";

const api = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || "/route",
  timeout: 30000,
});

export async function fetchLiveVehicles({ route_id } = {}) {
  const params = {};
  if (route_id !== undefined && route_id !== null && route_id !== "") {
    params.route_id = route_id;
  }
  const res = await api.get("/live", { params });
  return res.data.data || [];
}

export async function spawnLiveVehicle(payload) {
  const res = await api.post("/live/spawn", payload);
  return res.data.data || null;
}

export async function tickLiveVehicles() {
  const res = await api.post("/live/tick");
  return res.data;
}

export async function stopLiveVehicle(id) {
  const res = await api.post(`/live/${id}/stop`);
  return res.data.data || null;
}

export async function findLiveByAssignment(assignmentId) {
  const res = await api.get(`/live/by-assignment/${assignmentId}`);
  return res.data?.data ?? null;
}
