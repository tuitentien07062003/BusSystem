import { useEffect, useRef } from "react";
import L from "leaflet";
import { COLORS } from "@/engine/simConstants";

function makeBusIcon(status) {
  const color =
    status === "running"
      ? COLORS.go.bus
      : status === "finished"
        ? "#94A3B8"
        : COLORS.go.bus;

  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="34" height="34" viewBox="0 0 34 34">
    <circle cx="17" cy="17" r="15" fill="${color}" stroke="#FFFFFF" stroke-width="2"/>
    <text x="17" y="22" font-size="14" text-anchor="middle" fill="white" font-family="Arial">🚌</text>
  </svg>`;
  return L.divIcon({
    html: svg,
    className: "",
    iconSize: [34, 34],
    iconAnchor: [17, 17],
  });
}

function makeStopCircle(color, isTerminal) {
  return {
    radius: isTerminal ? 7 : 5,
    color: isTerminal ? COLORS.depot : color,
    fillColor: "#FFFFFF",
    fillOpacity: 1,
    weight: 2,
  };
}

function routeColor(routeId, directionId, colorsMap) {
  if (colorsMap && colorsMap[routeId]) return colorsMap[routeId];
  return directionId === 0 ? COLORS.go.route : COLORS.return.route;
}

export default function MapView({
  markers = [],
  routeMeta = null,
  routeColors = {},
}) {
  const containerRef = useRef(null);
  const mapRef = useRef(null);
  const layersRef = useRef({
    routes: new Map(),
    stops: [],
    busMarkers: new Map(),
  });
  const busStatusRef = useRef(new Map());
  const hasFittedRef = useRef(false);

  useEffect(() => {
    if (mapRef.current || !containerRef.current) return;

    const map = L.map(containerRef.current, {
      zoomControl: false,
      attributionControl: true,
    }).setView([10.82, 106.74], 13);

    L.control.zoom({ position: "bottomright" }).addTo(map);

    L.tileLayer(
      "https://server.arcgisonline.com/ArcGIS/rest/services/Canvas/World_Light_Gray_Base/MapServer/tile/{z}/{y}/{x}",
      {
        attribution: "© Esri, HERE, Garmin, © OpenStreetMap",
        maxZoom: 19,
      },
    ).addTo(map);

    mapRef.current = map;

    return () => {
      map.remove();
      mapRef.current = null;
      hasFittedRef.current = false;
    };
  }, []);

  useEffect(() => {
    const map = mapRef.current;
    if (!map) return;

    if (!routeMeta || Object.keys(routeMeta).length === 0) {
      layersRef.current.routes.forEach((layer) => map.removeLayer(layer));
      layersRef.current.stops.forEach((layer) => map.removeLayer(layer));
      layersRef.current.routes.clear();
      layersRef.current.stops = [];
      return;
    }

    const bounds = L.latLngBounds();
    const nextKeys = new Set(Object.keys(routeMeta));

    layersRef.current.routes.forEach((layer, key) => {
      if (!nextKeys.has(key)) {
        map.removeLayer(layer);
        layersRef.current.routes.delete(key);
      }
    });
    layersRef.current.stops.forEach((layer) => map.removeLayer(layer));
    layersRef.current.stops = [];

    Object.entries(routeMeta).forEach(([key, meta]) => {
      const { direction_id, shape, stops } = meta;
      if (!shape) return;

      const color = routeColor(meta.route_id, direction_id, routeColors);

      const oldLayer = layersRef.current.routes.get(key);
      if (oldLayer) map.removeLayer(oldLayer);

      const layer = L.geoJSON(shape, {
        style: {
          color,
          weight: direction_id === 0 ? 5 : 4,
          opacity: direction_id === 0 ? 0.9 : 0.6,
          dashArray: direction_id === 0 ? null : "10 6",
        },
      }).addTo(map);
      layersRef.current.routes.set(key, layer);

      if (layer.getBounds) {
        bounds.extend(layer.getBounds());
      }

      (stops || []).forEach((s, idx) => {
        const isTerminal = idx === 0 || idx === stops.length - 1;
        const m = L.circleMarker(
          [s.latitude, s.longitude],
          makeStopCircle(color, isTerminal),
        )
          .addTo(map)
          .bindPopup(
            `<div class="bus-popup">
              <b>${s.stop_name}</b>
              <div class="sub">Trạm ${s.stop_sequence} · ${
                direction_id === 0 ? "Chiều đi" : "Chiều về"
              }</div>
            </div>`,
          );
        layersRef.current.stops.push(m);
        bounds.extend([s.latitude, s.longitude]);
      });
    });

    if (bounds.isValid() && !hasFittedRef.current) {
      map.fitBounds(bounds, { padding: [40, 40], maxZoom: 15 });
      hasFittedRef.current = true;
    }
  }, [routeMeta, routeColors]);

  useEffect(() => {
    const map = mapRef.current;
    if (!map) return;

    const nextIds = new Set(markers.map((m) => m.id));

    layersRef.current.busMarkers.forEach((marker, id) => {
      if (!nextIds.has(id)) {
        map.removeLayer(marker);
        layersRef.current.busMarkers.delete(id);
        busStatusRef.current.delete(id);
      }
    });

    for (const m of markers) {
      const latlng = [m.latitude, m.longitude];
      let marker = layersRef.current.busMarkers.get(m.id);

      if (!marker) {
        marker = L.marker(latlng, {
          icon: makeBusIcon(m.status),
          zIndexOffset: 500 + m.id,
        })
          .addTo(map)
          .bindPopup(
            `<div class="bus-popup">
              <b>${m.route_short_name || m.route_code || `Tuyến ${m.route_id}`}</b>
              <div class="sub">${m.vehicle_code || ""}</div>
              <div class="sub">${m.license_plate || ""}</div>
            </div>`,
          );
        layersRef.current.busMarkers.set(m.id, marker);
        busStatusRef.current.set(m.id, m.status);
      } else {
        marker.setLatLng(latlng);

        const prevStatus = busStatusRef.current.get(m.id);
        if (prevStatus !== m.status) {
          marker.setIcon(makeBusIcon(m.status));
          busStatusRef.current.set(m.id, m.status);
        }
      }
    }
  }, [markers]);

  return (
    <div
      ref={containerRef}
      className="flex-1 h-screen bg-[#0A0E1A]"
      style={{ minHeight: 0 }}
    />
  );
}
