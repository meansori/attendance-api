const attendanceModel = require("../models/attendanceModel");

const checkIn = async (req, res) => {
  try {
    const { event_id, status_id, notes } = req.body;
    const user_id = req.user.userId; // from JWT token
    const check_in = new Date();

    // Check if already checked in
    const existingAttendance = await attendanceModel.checkAttendance(event_id, user_id);
    if (existingAttendance) {
      return res.status(400).json({ message: "Already checked in for this event" });
    }

    // Create attendance record
    const attendanceId = await attendanceModel.createAttendance({
      event_id,
      user_id,
      status_id,
      check_in,
      check_out: null,
      notes,
    });

    res.status(201).json({ message: "Check-in successful", attendanceId });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const getAttendanceByEvent = async (req, res) => {
  try {
    const { event_id } = req.params;
    const attendance = await attendanceModel.getAttendanceByEvent(event_id);
    res.status(200).json(attendance);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const getMonthlyAttendanceSummary = async (req, res) => {
  try {
    const { year, month } = req.params;
    const summary = await attendanceModel.getMonthlyAttendanceSummary(year, month);
    res.status(200).json(summary);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const getAttendanceStatistics = async (req, res) => {
  try {
    const { period_type, date } = req.params;
    const statistics = await attendanceModel.getAttendanceStatistics(period_type, date);
    res.status(200).json(statistics);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

module.exports = {
  checkIn,
  getAttendanceByEvent,
  getMonthlyAttendanceSummary,
  getAttendanceStatistics,
};
