import { useEffect, useRef, useState } from "react";

function pickRouteShortName(r) {
  return r?.route_short_name || r?.route_code || r?.code || `#${r.id}`;
}

export default function HeaderSection({
  routes = [],
  selectedRouteIds = [],
  onToggleRoute = () => {},
  onSelectAll,
  onClearAll,
  currentDir = "go",
  onSetCurrentDir = () => {},
}) {
  const [open, setOpen] = useState(false);
  const boxRef = useRef(null);

  useEffect(() => {
    if (!open) return;
    const onClick = (e) => {
      if (boxRef.current && !boxRef.current.contains(e.target)) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", onClick);
    return () => document.removeEventListener("mousedown", onClick);
  }, [open]);

  const selectedRoutes = routes.filter((r) => selectedRouteIds.includes(r.id));
  const summary =
    selectedRoutes.length === 0
      ? "Chọn tuyến…"
      : selectedRoutes.length <= 2
        ? selectedRoutes.map(pickRouteShortName).join(", ")
        : `${selectedRoutes.length} tuyến đã chọn`;

  return (
    <div className="bg-white border-b border-[#d0d7e2] px-5 pt-4 pb-3">
      <h2 className="flex items-center gap-2 mb-3">
        <span className="text-[15px] font-semibold text-[#1a2332]">Tuyến</span>

        {/* Dropdown multi-select — giữ nguyên design cũ */}
        <div ref={boxRef} className="relative">
          <button
            type="button"
            onClick={() => setOpen((o) => !o)}
            className="flex items-center justify-between gap-1 rounded-md border border-slate-300 bg-white px-2 py-1 text-sm min-w-[180px] max-w-[260px]"
          >
            <span className="truncate">{summary}</span>
            <span>▾</span>
          </button>
          {open && (
            <div className="absolute left-0 top-full z-50 mt-1 w-72 rounded-md border border-slate-200 bg-white shadow-lg">
              <div className="flex items-center justify-between border-b px-2 py-1.5 text-xs">
                <button
                  className="text-[#169BA2] hover:underline"
                  onClick={() => onSelectAll?.()}
                >
                  Chọn tất cả
                </button>
                <button
                  className="text-slate-500 hover:underline"
                  onClick={() => onClearAll?.()}
                >
                  Bỏ chọn
                </button>
              </div>
              <div className="max-h-72 overflow-y-auto">
                {routes.map((r) => {
                  const checked = selectedRouteIds.includes(r.id);
                  return (
                    <label
                      key={r.id}
                      className="flex cursor-pointer items-center gap-2 px-2 py-1.5 text-sm hover:bg-slate-50"
                    >
                      <input
                        type="checkbox"
                        checked={checked}
                        onChange={() => onToggleRoute(r.id)}
                      />
                      <span className="truncate">
                        {pickRouteShortName(r)}
                        {r.route_long_name ? ` · ${r.route_long_name}` : ""}
                      </span>
                    </label>
                  );
                })}
              </div>
            </div>
          )}
        </div>
      </h2>

      <div className="flex gap-1.5">
        <button
          onClick={() => onSetCurrentDir("go")}
          className={`flex-1 py-2 rounded-md text-[11px] font-bold transition-all cursor-pointer ${
            currentDir === "go"
              ? "bg-[#169BA2] text-white border border-[#169BA2] shadow-sm"
              : "bg-[#e9edf2] text-[#169BA2] border border-[#A8D5D8] hover:bg-[#E6F4F5]"
          }`}
        >
          ↗ LƯỢT ĐI
        </button>
        <button
          onClick={() => onSetCurrentDir("return")}
          className={`flex-1 py-2 rounded-md text-[11px] font-bold transition-all cursor-pointer ${
            currentDir === "return"
              ? "bg-[#169BA2] text-white border border-[#169BA2] shadow-sm"
              : "bg-[#e9edf2] text-[#169BA2] border border-[#A8D5D8] hover:bg-[#E6F4F5]"
          }`}
        >
          ↙ LƯỢT VỀ
        </button>
      </div>
    </div>
  );
}
