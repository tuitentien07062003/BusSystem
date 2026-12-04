import { DataTypes } from "sequelize";
import { sequelize } from "../config/database.js";

const LiveVehiclePosition = sequelize.define(
  "LiveVehiclePosition",
  {
    id: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    assignment_id: { type: DataTypes.INTEGER, allowNull: true },
    vehicle_id: { type: DataTypes.INTEGER, allowNull: true },
    route_id: { type: DataTypes.INTEGER, allowNull: true },
    pattern_id: { type: DataTypes.INTEGER, allowNull: true },
    latitude: { type: DataTypes.FLOAT, allowNull: false },
    longitude: { type: DataTypes.FLOAT, allowNull: false },
    bearing: { type: DataTypes.FLOAT, defaultValue: 0 },
    current_index: { type: DataTypes.INTEGER, defaultValue: 0 },
    segment_progress: { type: DataTypes.FLOAT, defaultValue: 0 },
    status: { type: DataTypes.STRING(20), defaultValue: "running" },
    updated_at: { type: DataTypes.DATE, defaultValue: DataTypes.NOW },
    created_at: { type: DataTypes.DATE, defaultValue: DataTypes.NOW },
  },
  {
    tableName: "live_vehicle_positions",
    timestamps: false,
  },
);

export default LiveVehiclePosition;
