import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import { connectDB } from "./config/database.js";
import "./models/index.js";
import routes from "./routes/index.js";

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json({ limit: "15mb" }));
app.use(express.urlencoded({ extended: true, limit: "15mb" }));

app.get("/", (req, res) => {
  res.json({ status: "ok", service: "PassengerService" });
});

app.use("/passenger", routes);

app.use((req, res) => {
  res.status(404).json({ error: "Endpoint không tồn tại." });
});

app.use((err, req, res, next) => {
  console.error("[PassengerService Error]", err);
  res.status(err.status || 500).json({ error: err.message || "Lỗi server." });
});

const PORT = process.env.PORT || 3002;

async function start() {
  try {
    await connectDB();
      app.listen(PORT, () => {
        console.log(`Server đang chạy trên cổng ${PORT}`);
      });
  } catch (err) {
    console.error("[DB] Không kết nối được database:", err.message);
    process.exit(1);
  }
}

start();
