import { useEffect, useMemo, useRef, useState } from "react";
import MapView from "../components/MapView";
import Sidebar from "../components/Sidebar/Sidebar";
import { fetchLiveVehicles } from "../api/liveTrackingApi";
import { fetchRoutes, fetchFullRoute } from "../api/routesApi";
import { fetchVehicles } from "../api/vehiclesApi";

const POLL_INTERVAL_MS = 10000;

const ROUTE_COLORS = [
  "#2563EB",
  "#DC2626",
  "#16A34A",
  "#D97706",
  "#7C3AED",
  "#0891B2",
  "#DB2777",
  "#65A30D",
  "#0D9488",
  "#B45309",
  "#4338CA",
  "#BE123C",
  "#059669",
  "#7C2D12",
  "#6D28D9",
  "#0F766E",
];

function pickRouteShortName(r) {
  return (
    r?.route_short_name || r?.route_code || r?.code || r?.short_name || null
  );
}
function pickRouteLongName(r) {
  return r?.route_long_name || r?.route_name || r?.name || r?.long_name || null;
}

export function SimulatorPage() {
  const [liveVehicles, setLiveVehicles] = useState([]);
  const [routes, setRoutes] = useState([]);
  const [vehicles, setVehicles] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [lastUpdated, setLastUpdated] = useState(null);
  const [routeMeta, setRouteMeta] = useState({});
  const [selectedRouteIds, setSelectedRouteIds] = useState([]);
  const [currentDir, setCurrentDir] = useState("go");
  const targetDir = currentDir === "go" ? 0 : 1;

  const didAutoSelect = useRef(false);

  const toggleRoute = (id) => {
    setSelectedRouteIds((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id],
    );
  };
  const selectAll = () => setSelectedRouteIds(routes.map((r) => r.id));
  const clearAll = () => setSelectedRouteIds([]);

  useEffect(() => {
    let cancelled = false;
    async function tick() {
      try {
        const data = await fetchLiveVehicles();
        if (!cancelled) {
          setLiveVehicles(Array.isArray(data) ? data : []);
          setLastUpdated(new Date());
          setError(null);
        }
      } catch (e) {
        if (!cancelled) {
          console.error("[SimulatorPage] fetchLiveVehicles:", e);
          setError("Không tải được vị trí xe. Sẽ thử lại sau 10s.");
        }
      } finally {
        if (!cancelled) setLoading(false);
      }
    }
    tick();
    const id = setInterval(tick, POLL_INTERVAL_MS);
    return () => {
      cancelled = true;
      clearInterval(id);
    };
  }, []);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const [r, v] = await Promise.all([fetchRoutes(), fetchVehicles()]);
        if (!cancelled) {
          setRoutes(Array.isArray(r) ? r : (r?.data ?? []));
          setVehicles(Array.isArray(v) ? v : (v?.data ?? []));
        }
      } catch (e) {
        console.error("[SimulatorPage] load lookups:", e);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, []);

  useEffect(() => {
    if (
      !didAutoSelect.current &&
      routes.length > 0 &&
      selectedRouteIds.length === 0
    ) {
      setSelectedRouteIds([routes[0].id]);
      didAutoSelect.current = true;
    }
  }, [routes, selectedRouteIds.length]);

  const selectedKey = useMemo(
    () =>
      [...selectedRouteIds]
        .filter(Boolean)
        .sort((a, b) => a - b)
        .join(","),
    [selectedRouteIds],
  );

  useEffect(() => {
    if (!selectedKey) {
      setRouteMeta({});
      return;
    }
    const ids = selectedKey.split(",").map(Number).filter(Boolean);
    let cancelled = false;

    (async () => {
      try {
        const results = await Promise.all(
          ids.map((id) => fetchFullRoute(id).catch(() => null)),
        );
        if (cancelled) return;

        const meta = {};
        results.forEach((result) => {
          if (!result?.route?.id) return;
          const shortName = pickRouteShortName(result.route);
          const longName = pickRouteLongName(result.route);
          (result.patterns || []).forEach((pattern) => {
            meta[`${result.route.id}:${pattern.direction_id}`] = {
              route_id: result.route.id,
              route_code: shortName,
              route_name: longName,
              direction_id: pattern.direction_id,
              shape: pattern.shape,
              stops: pattern.stops || [],
            };
          });
        });
        setRouteMeta(meta);
      } catch (e) {
        console.error("[SimulatorPage] load route shape:", e);
      }
    })();

    return () => {
      cancelled = true;
    };
  }, [selectedKey]);

  const visibleRouteMeta = useMemo(() => {
    if (!routeMeta) return null;
    return Object.fromEntries(
      Object.entries(routeMeta).filter(([, m]) => m.direction_id === targetDir),
    );
  }, [routeMeta, targetDir]);

  const routeMap = useMemo(() => {
    const m = new Map();
    for (const r of routes) m.set(r.id, r);
    return m;
  }, [routes]);

  const vehicleMap = useMemo(() => {
    const m = new Map();
    for (const v of vehicles) m.set(v.id, v);
    return m;
  }, [vehicles]);

  const routeColors = useMemo(() => {
    const ids = [...selectedRouteIds].sort((a, b) => a - b);
    const m = {};
    ids.forEach((id, idx) => {
      m[id] = ROUTE_COLORS[idx % ROUTE_COLORS.length];
    });
    return m;
  }, [selectedRouteIds]);

  const markers = useMemo(() => {
    return liveVehicles.map((lv) => {
      const route = routeMap.get(lv.route_id);
      const vehicle = vehicleMap.get(lv.vehicle_id);
      return {
        ...lv,
        route_short_name:
          lv.route_short_name || pickRouteShortName(route) || null,
        route_name:
          lv.route_long_name ||
          pickRouteLongName(route) ||
          `Tuyến ${lv.route_id}`,
        route_color: routeColors[lv.route_id] || "#2563EB",
        vehicle_code: vehicle?.vehicle_code || `XE ${lv.vehicle_id ?? "?"}`,
        license_plate: vehicle?.license_plate || null,
      };
    });
  }, [liveVehicles, routeMap, vehicleMap, routeColors]);

  const visibleMarkers = useMemo(() => {
    return markers.filter((m) => {
      if (!selectedRouteIds.includes(m.route_id)) return false;
      if (m.direction_id !== undefined) {
        return m.direction_id === targetDir;
      }
      return true;
    });
  }, [markers, selectedRouteIds, targetDir]);

  return (
    <div className="flex h-screen w-full overflow-hidden bg-slate-50">
      <Sidebar
        liveVehicles={visibleMarkers}
        loading={loading}
        lastUpdated={lastUpdated}
        routes={routes}
        selectedRouteIds={selectedRouteIds}
        onToggleRoute={toggleRoute}
        onSelectAll={selectAll}
        onClearAll={clearAll}
        currentDir={currentDir}
        onSetCurrentDir={setCurrentDir}
      />

      <main className="relative flex-1">
        {error && (
          <div className="absolute left-4 top-4 z-10 rounded-md bg-red-50 px-3 py-2 text-sm text-red-700 shadow">
            {error}
          </div>
        )}

        <MapView
          markers={visibleMarkers}
          routeMeta={routeMeta}
          routeColors={routeColors}
        />

        <div className="absolute bottom-4 right-4 z-10 rounded-md bg-white/90 px-3 py-2 text-xs text-slate-600 shadow">
          {lastUpdated
            ? `Cập nhật: ${lastUpdated.toLocaleTimeString("vi-VN")}`
            : "Đang tải..."}
          {" · "}
          {visibleMarkers.length} xe · {selectedRouteIds.length} tuyến ·{" "}
          {currentDir === "go" ? "LƯỢT ĐI" : "LƯỢT VỀ"}
        </div>
      </main>
    </div>
  );
}
