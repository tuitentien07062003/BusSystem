import axios from "axios";

const BASE_URL = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || "/api",
  timeout: 20000,
});

const ROUTE_PREFIX = "/route";

async function _fetch(path) {
  const res = await fetch(`${BASE_URL}${path}`);
  if (!res.ok) {
    const err = new Error(`ETA API ${res.status}`);
    err.status = res.status;
    throw err;
  }
  return res.json();
}

export function getEtaForStop(routeId, stopId) {
  const qs = new URLSearchParams({ stopId: String(stopId) }).toString();
  return _fetch(`${ROUTE_PREFIX}/eta/route/${routeId}?${qs}`);
}

export function getEtaForAllStops(routeId, limit = 5) {
  const qs = new URLSearchParams({ limit: String(limit) }).toString();
  return _fetch(`${ROUTE_PREFIX}/eta/route/${routeId}/all?${qs}`);
}

export function getEtaSummary(routeId) {
  const qs = new URLSearchParams({ limit: "1" }).toString();
  return _fetch(`${ROUTE_PREFIX}/eta/route/${routeId}/all?${qs}`);
}
