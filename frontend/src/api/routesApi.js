import axios from "axios";

const api = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || "/route",
  timeout: 25000,
});

const fullRouteCache = new Map();
const CACHE_TTL_MS = 5 * 60 * 1000;
const MAX_CACHE_SIZE = 100;

export async function fetchRoutes({ page = 1, limit = 20, is_active, q } = {}) {
  const params = { page, limit };
  if (typeof is_active === "boolean") params.is_active = is_active;
  if (q && q.trim()) params.q = q.trim();
  const res = await api.get("/routes", { params });
  return res.data;
}

export async function fetchRouteById(id) {
  const res = await api.get(`/routes/${id}`);
  return res.data;
}

export async function fetchFullRoute(id, { force = false } = {}) {
  const key = String(id);
  const now = Date.now();

  if (!force) {
    const cached = fullRouteCache.get(key);
    if (cached && now - cached.ts < CACHE_TTL_MS) {
      return cached.data;
    }
  }

  const res = await api.get(`/routes/${id}/full`);
  const data = res.data?.data ?? res.data;

  if (fullRouteCache.size >= MAX_CACHE_SIZE) {
    let oldestKey = null;
    let oldestTs = Infinity;
    for (const [k, v] of fullRouteCache) {
      if (v.ts < oldestTs) {
        oldestTs = v.ts;
        oldestKey = k;
      }
    }
    if (oldestKey) fullRouteCache.delete(oldestKey);
  }

  fullRouteCache.set(key, { data, ts: now });
  return data;
}

export function invalidateFullRouteCache(id) {
  if (id === undefined) fullRouteCache.clear();
  else fullRouteCache.delete(String(id));
}

export async function fetchRouteStats() {
  const res = await api.get("/routes/stats");
  return res.data;
}

export async function updateRoute(id, payload) {
  const res = await api.put(`/routes/${id}`, payload);
  return res.data;
}

export async function changeRouteStatus(id, is_active) {
  const res = await api.patch(`/routes/${id}/status`, { is_active });
  return res.data;
}

export async function fetchDepotsForComposer() {
  const res = await api.get("/routes/composer/depots");
  return res.data.data || [];
}

export async function searchStopsForComposer({ q = "", limit = 50 } = {}) {
  const res = await api.get("/routes/composer/stops/search", {
    params: { q, limit },
    timeout: 15000,
  });
  return res.data.data || [];
}

export async function previewRoute(payload) {
  const res = await api.post("/routes/composer/preview", payload, {
    timeout: 30000,
  });
  return res.data;
}

export async function saveComposedRoute(payload) {
  const res = await api.post("/routes/composer/save", payload, {
    timeout: 60000,
  });
  return res.data;
}

export async function deleteComposedRoute(id) {
  const res = await api.delete(`/routes/composer/${id}`);
  return res.data;
}

export async function matchStops(payload) {
  const res = await api.post("/routes/composer/match-stops", payload, {
    timeout: 20000,
  });
  return res.data;
}
