import "dotenv/config";
process.env.TZ = process.env.TZ || "Asia/Ho_Chi_Minh";

import express from "express";
import cors from "cors";
import cron from "node-cron";
import { connectDB, sequelize } from "./config/database.js";
import "./models/associations.js";
import routes from "./routes/index.js";
import * as autoTrack from "./services/autoTrackService.js";

const app = express();
const PORT = process.env.PORT || 3001;

app.use(cors());
app.use(express.json({ limit: "10mb" }));
app.use(express.urlencoded({ extended: true }));

if (process.env.NODE_ENV !== "production") {
  app.use((req, res, next) => {
    const start = Date.now();
    res.on("finish", () => {
      const ms = Date.now() - start;
      console.log(
        `[${req.method}] ${req.originalUrl} → ${res.statusCode} (${ms}ms)`,
      );
    });
    next();
  });
}

app.get("/", (req, res) => {
  res.json({
    status: "ok",
    service: "FleetService",
    version: "1.0.0",
    timestamp: new Date().toISOString(),
  });
});

app.use("/fleet", routes);

app.use((req, res) => {
  res.status(404).json({ error: "Endpoint không tồn tại." });
});

app.use((err, req, res, next) => {
  console.error("[FleetService Error]", err);
  res.status(err.status || 500).json({ error: err.message || "Lỗi server." });
});

let server;
let cronTen;
let cronMove;

async function start() {
  try {
    // 1. Kết nối DB trước (nhớ để connectDB() ném lỗi khi kết nối thất bại)
    await connectDB();

    const models = Object.keys(sequelize.models);
    console.log(
      `[Models] Đã load ${models.length} model: ${models.join(", ")}`,
    );

    // 2. Khôi phục trạng thái sau khi đã có kết nối DB hợp lệ
    try {
      await autoTrack.recoverRunningState();
      console.log("[AutoTrack] Đã khôi phục trạng thái.");
    } catch (e) {
      console.warn("[AutoTrack] Không khôi phục được:", e.message);
    }

    // 3. Đăng ký cron sau khi DB và trạng thái đã sẵn sàng
    cronTen = cron.schedule("* * * * *", async () => {
      try {
        await autoTrack.runSpawnStopTick();
      } catch (e) {
        console.error("[cron spawn/stop]", e);
      }
    });

    cronMove = cron.schedule("*/10 * * * * *", async () => {
      try {
        await autoTrack.runMoveTick();
      } catch (e) {
        console.error("[cron tick]", e);
      }
    });
    console.log(
      "[Cron] Auto-track đã đăng ký (spawn/stop 1 phút, move 10 giây).",
    );

    // 4. Cuối cùng mới mở port nhận request bên ngoài
    server = app.listen(PORT, () => {
      console.log(`Server đang chạy trên cổng ${PORT}`);
    });
  } catch (err) {
    console.error("[Startup] Lỗi khởi động FleetService:", err.message);
    process.exit(1);
  }
}

async function shutdown(signal) {
  console.log(`\n[${signal}] Đang tắt FleetService...`);
  try {
    if (cronTen) {
      cronTen.stop();
      console.log("[Cron] Đã dừng auto-track (spawn/stop).");
    }
    if (cronMove) {
      cronMove.stop();
      console.log("[Cron] Đã dừng auto-track (move).");
    }
    if (server) {
      await new Promise((resolve, reject) =>
        server.close((err) => (err ? reject(err) : resolve())),
      );
      console.log("[Server] Đã đóng HTTP server.");
    }
    await sequelize.close();
    console.log("[DB] Đã đóng kết nối database.");
    process.exit(0);
  } catch (err) {
    console.error("[Shutdown] Lỗi:", err.message);
    process.exit(1);
  }
}

process.on("SIGINT", () => shutdown("SIGINT"));
process.on("SIGTERM", () => shutdown("SIGTERM"));
process.on("unhandledRejection", (reason) => {
  console.error("[unhandledRejection]", reason);
});
process.on("uncaughtException", (err) => {
  console.error("[uncaughtException]", err);
});

start();
