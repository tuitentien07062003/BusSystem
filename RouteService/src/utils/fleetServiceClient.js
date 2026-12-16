const FLEET_URL = "https://fleet-service-ku0q.onrender.com/fleet";

const cache = new Map();
const CACHE_TTL_MS = 10_000;

export async function getAssignmentContext(assignmentId) {
  const key = `ctx:${assignmentId}`;
  const cached = cache.get(key);
  if (cached && Date.now() - cached.at < CACHE_TTL_MS) {
    return cached.data;
  }

  const res = await fetch(`${FLEET_URL}/assignments/${assignmentId}`);
  if (!res.ok) {
    const err = new Error(`FleetService trả về ${res.status}`);
    err.status = res.status;
    throw err;
  }
  const json = await res.json();
  const payload = json.data ?? json;

  const ctx = {
    start_time: payload.start_time,
    end_time: payload.end_time,
    date: payload.date,
    vehicle_code: payload.vehicle?.vehicle_code ?? null,
  };

  cache.set(key, { data: ctx, at: Date.now() });
  return ctx;
}
