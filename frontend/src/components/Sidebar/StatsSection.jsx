export default function StatsSection({ liveVehicles = [] }) {
  return (
    <div className="border-b border-slate-200 p-3 text-sm">
      <span className="font-medium">Xe đang chạy:</span>{" "}
      <span className="text-emerald-600 font-semibold">
        {liveVehicles.length}
      </span>
    </div>
  );
}
