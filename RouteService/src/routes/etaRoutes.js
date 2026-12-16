import express from "express";
import * as c from "../controllers/etaController.js";

const router = express.Router();

router.get("/route/:routeId", c.etaForStop);
router.get("/route/:routeId/all", c.etaForAllStops);

export default router;
