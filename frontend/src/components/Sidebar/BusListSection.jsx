export default function BusListSection({
  liveVehicles = [],
  loading,
  lastUpdated,
}) {
  if (loading)
    return <div className="p-4 text-sm text-slate-500">Đang tải...</div>;
  if (liveVehicles.length === 0)
    return (
      <div className="p-4 text-sm text-slate-500">
        Chưa có xe nào đang chạy trên tuyến đã chọn.
      </div>
    );

  const grouped = new Map();
  for (const v of liveVehicles) {
    const key = v.route_id ?? "unknown";
    if (!grouped.has(key)) grouped.set(key, []);
    grouped.get(key).push(v);
  }

  return (
    <div className="flex-1 overflow-y-auto p-3">
      {[...grouped.entries()].map(([routeId, list]) => {
        const first = list[0];
        return (
          <div key={routeId} className="mb-4">
            <div className="mb-2 flex items-center gap-2">
              <span
                className="px-2 py-0.5 rounded text-xs font-bold text-white"
                style={{ backgroundColor: first.route_color || "#2563EB" }}
              >
                {first.route_short_name || `#${routeId}`}
              </span>
              <span className="text-xs text-slate-600 truncate">
                {first.route_name}
              </span>
              <span className="text-xs text-slate-400 ml-auto">
                {list.length} xe
              </span>
            </div>

            {list.map((v) => (
              <div
                key={v.id}
                className="mb-2 rounded border border-slate-200 p-2 text-sm"
              >
                <div className="flex items-center justify-between">
                  <div className="font-semibold">{v.vehicle_code}</div>
                  <div className="text-xs text-slate-500">
                    {v.license_plate || "—"}
                  </div>
                </div>
                <div className="text-xs text-slate-400 mt-0.5">
                  Cập nhật:{" "}
                  {v.updated_at
                    ? new Date(v.updated_at).toLocaleTimeString("vi-VN")
                    : "—"}
                </div>
              </div>
            ))}
          </div>
        );
      })}
    </div>
  );
}
