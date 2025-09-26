const pool = require("../config/db");

const checkAttendance = async (eventId, userId) => {
  const [rows] = await pool.query("SELECT * FROM attendance WHERE event_id = ? AND user_id = ?", [eventId, userId]);
  return rows[0];
};

const createAttendance = async (attendance) => {
  const { event_id, user_id, status_id, check_in, check_out, notes } = attendance;
  const [result] = await pool.query("INSERT INTO attendance (event_id, user_id, status_id, check_in, check_out, notes) VALUES (?, ?, ?, ?, ?, ?)", [
    event_id,
    user_id,
    status_id,
    check_in,
    check_out,
    notes,
  ]);
  return result.insertId;
};

const getAttendanceByEvent = async (eventId) => {
  const [rows] = await pool.query(
    `SELECT a.*, u.full_name, u.email, s.name as status_name 
         FROM attendance a 
         JOIN users u ON a.user_id = u.id 
         JOIN attendance_status s ON a.status_id = s.id 
         WHERE a.event_id = ?`,
    [eventId]
  );
  return rows;
};

const getMonthlyAttendanceSummary = async (year, month) => {
  const [rows] = await pool.query(
    `SELECT m.*, u.full_name 
         FROM monthly_attendance_summary m 
         JOIN users u ON m.user_id = u.id 
         WHERE m.year = ? AND m.month = ?`,
    [year, month]
  );
  return rows;
};

const getAttendanceStatistics = async (periodType, date) => {
  let query;
  let params;

  if (periodType === "daily") {
    query = "SELECT * FROM attendance_statistics WHERE period_type = ? AND stat_date = ?";
    params = ["daily", date];
  } else if (periodType === "weekly") {
    query = "SELECT * FROM attendance_statistics WHERE period_type = ? AND stat_date = ?";
    params = ["weekly", date];
  } else if (periodType === "monthly") {
    query = "SELECT * FROM attendance_statistics WHERE period_type = ? AND stat_date = ?";
    params = ["monthly", date];
  } else if (periodType === "yearly") {
    query = "SELECT * FROM attendance_statistics WHERE period_type = ? AND stat_date = ?";
    params = ["yearly", date];
  } else {
    throw new Error("Invalid period type");
  }

  const [rows] = await pool.query(query, params);
  return rows;
};

module.exports = {
  checkAttendance,
  createAttendance,
  getAttendanceByEvent,
  getMonthlyAttendanceSummary,
  getAttendanceStatistics,
};
