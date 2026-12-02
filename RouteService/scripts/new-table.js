import sequelize from "../src/config/database.js";

async function up() {
  console.log("Đang tạo bảng live_vehicle_positions...");

  await sequelize.query(`
    CREATE TABLE IF NOT EXISTS live_vehicle_positions (
      id SERIAL PRIMARY KEY,
      assignment_id INTEGER,       -- ID của ca làm việc/phân công (nếu có)
      vehicle_id INTEGER,          -- ID xe
      route_id INTEGER,            -- ID tuyến
      pattern_id INTEGER,          -- ID lộ trình (chiều đi/về)
      latitude FLOAT NOT NULL,
      longitude FLOAT NOT NULL,
      bearing FLOAT DEFAULT 0,     -- Hướng xe chạy (độ)
      current_index INTEGER DEFAULT 0, -- Đang ở đoạn thứ mấy của polyline
      status VARCHAR(20) DEFAULT 'running',
      updated_at TIMESTAMP DEFAULT NOW(),
      created_at TIMESTAMP DEFAULT NOW()
    );
  `);

  console.log("✅ Đã tạo bảng live_vehicle_positions");
  process.exit(0);
}

up().catch((err) => {
  console.error("❌ Lỗi:", err);
  process.exit(1);
});
