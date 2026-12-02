import HeaderSection from "./HeaderSection";
import ClockSection from "./ClockSection";
import StatsSection from "./StatsSection";
import BusListSection from "./BusListSection";

export default function Sidebar({
  liveVehicles,
  loading,
  lastUpdated,
  routes,
  selectedRouteIds,
  onToggleRoute,
  onSelectAll,
  onClearAll,
  currentDir,
  onSetCurrentDir,
}) {
  return (
    <aside className="...">
      <HeaderSection
        routes={routes}
        selectedRouteIds={selectedRouteIds}
        onToggleRoute={onToggleRoute}
        onSelectAll={onSelectAll}
        onClearAll={onClearAll}
        currentDir={currentDir}
        onSetCurrentDir={onSetCurrentDir}
      />
      <ClockSection />
      <BusListSection
        liveVehicles={liveVehicles}
        loading={loading}
        lastUpdated={lastUpdated}
      />
    </aside>
  );
}
