const express = require("express");
const router = express.Router();
const attendanceController = require("../controllers/attendanceController");
const authMiddleware = require("../middleware/authMiddleware");

router.post("/checkin", authMiddleware, attendanceController.checkIn);
router.get("/event/:event_id", authMiddleware, attendanceController.getAttendanceByEvent);
router.get("/summary/:year/:month", authMiddleware, attendanceController.getMonthlyAttendanceSummary);
router.get("/statistics/:period_type/:date", authMiddleware, attendanceController.getAttendanceStatistics);

module.exports = router;
