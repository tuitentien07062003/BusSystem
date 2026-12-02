import { useEffect, useState } from "react";
import { fetchLiveVehicles } from "../api/liveTrackingApi.js";

export function useLiveVehicles(intervalMs = 10000) {
  const [vehicles, setVehicles] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let cancelled = false;
    async function tick() {
      try {
        const data = await fetchLiveVehicles();
        if (!cancelled) setVehicles(data);
      } catch (e) {
        console.error("[useLiveVehicles]", e);
      } finally {
        if (!cancelled) setLoading(false);
      }
    }
    tick();
    const id = setInterval(tick, intervalMs);
    return () => {
      cancelled = true;
      clearInterval(id);
    };
  }, [intervalMs]);

  return { vehicles, loading };
}
