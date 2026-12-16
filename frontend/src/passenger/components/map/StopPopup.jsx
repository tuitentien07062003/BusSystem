import { useEffect, useRef, useState } from "react";
import { getEtaForStop } from "../../../api/etaApi";

const POLL_INTERVAL_MS = 10_000;

function confidenceToDots(c) {
  if (c === "high") return 3;
  if (c === "medium") return 2;
  return 1;
}

function confidenceColor(c) {
  if (c === "high") return "#16a34a";
  if (c === "medium") return "#ca8a04";
  return "#dc2626";
}

export function StopPopup({ routeId, stopId, stopName }) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const mountedRef = useRef(true);

  const stopIdInt = Number.isInteger(stopId) ? stopId : parseInt(stopId, 10);
  const routeIdInt = Number.isInteger(routeId)
    ? routeId
    : parseInt(routeId, 10);

  useEffect(() => {
    mountedRef.current = true;

    if (!Number.isInteger(stopIdInt) || !Number.isInteger(routeIdInt)) {
      setError("Mã tuyến hoặc mã điểm dừng không hợp lệ.");
      setLoading(false);
      return;
    }

    const fetchEta = async () => {
      try {
        const res = await getEtaForStop(routeIdInt, stopIdInt);
        if (mountedRef.current) {
          setData(res);
          setError(null);
        }
      } catch (err) {
        if (mountedRef.current) {
          setError(
            err.status === 503
              ? "Hệ thống tính ETA tạm thời không khả dụng."
              : "Không tải được dữ liệu ETA.",
          );
        }
      } finally {
        if (mountedRef.current) setLoading(false);
      }
    };

    fetchEta();
    const timer = setInterval(fetchEta, POLL_INTERVAL_MS);

    const onVisibility = () => {
      if (document.hidden) {
        clearInterval(timer);
      } else {
        fetchEta();
      }
    };
    document.addEventListener("visibilitychange", onVisibility);

    return () => {
      mountedRef.current = false;
      clearInterval(timer);
      document.removeEventListener("visibilitychange", onVisibility);
    };
  }, [routeIdInt, stopIdInt]);

  if (loading) {
    return (
      <div style={{ padding: 12, fontSize: 13 }}>Đang tính thời gian đến…</div>
    );
  }

  if (error) {
    return (
      <div style={{ padding: 12, fontSize: 13, color: "#ea580c" }}>{error}</div>
    );
  }

  if (!data || !data.vehicles || data.vehicles.length === 0) {
    return (
      <div style={{ padding: 12 }}>
        {stopName && (
          <div style={{ fontWeight: 700, marginBottom: 4 }}>{stopName}</div>
        )}
        <div style={{ fontSize: 12, color: "#6A7A9A" }}>
          Không có xe đang hoạt động trên tuyến này
        </div>
      </div>
    );
  }

  const valid = data.vehicles.filter((v) => v.eta_minutes !== null);
  const passed = data.vehicles.filter(
    (v) => v.eta_minutes === null && v.reason === "Xe đã qua trạm",
  );

  return (
    <div style={{ padding: 12, minWidth: 220 }}>
      {stopName && (
        <div style={{ fontWeight: 700, marginBottom: 6 }}>{stopName}</div>
      )}

      {valid.length === 0 && passed.length > 0 && (
        <div style={{ fontSize: 12, color: "#6A7A9A" }}>
          Xe đã qua trạm này. Xem trạm kế tiếp.
        </div>
      )}

      {valid.length > 0 && (
        <ul style={{ listStyle: "none", padding: 0, margin: 0 }}>
          {valid.slice(0, 3).map((v) => (
            <li
              key={v.assignment_id}
              style={{
                display: "flex",
                justifyContent: "space-between",
                alignItems: "center",
                fontSize: 13,
                padding: "3px 0",
              }}
            >
              <span>🚌 {v.vehicle_code || `Xe #${v.vehicle_id}`}</span>
              <span style={{ display: "flex", alignItems: "center", gap: 6 }}>
                <span style={{ fontWeight: 600, color: "#2563eb" }}>
                  {v.eta_minutes < 1
                    ? "Sắp đến"
                    : `${Math.round(v.eta_minutes)} phút`}
                </span>
                <span
                  style={{ color: confidenceColor(v.confidence), fontSize: 10 }}
                >
                  {"●".repeat(confidenceToDots(v.confidence))}
                </span>
              </span>
            </li>
          ))}
        </ul>
      )}

      {valid.length > 3 && (
        <div style={{ fontSize: 11, color: "#6A7A9A", marginTop: 4 }}>
          + {valid.length - 3} xe khác đang trên tuyến
        </div>
      )}

      {data.generated_at && (
        <div style={{ fontSize: 10, color: "#9CA3AF", marginTop: 6 }}>
          Cập nhật: {new Date(data.generated_at).toLocaleTimeString("vi-VN")}
        </div>
      )}
    </div>
  );
}
