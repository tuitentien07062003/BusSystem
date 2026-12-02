import express from "express";
import * as c from "../controllers/liveTrackingController.js";

const router = express.Router();

router.get("/", c.list);
router.post("/spawn", c.spawn);
router.post("/tick", c.tick);
router.get("/by-assignment/:assignmentId", c.findByAssignment);
router.post("/:id/stop", c.stop);

export default router;
