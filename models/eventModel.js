const pool = require("../config/db");

const getAllEvents = async () => {
  const [rows] = await pool.query("SELECT * FROM events");
  return rows;
};

const getEventById = async (id) => {
  const [rows] = await pool.query("SELECT * FROM events WHERE id = ?", [id]);
  return rows[0];
};

const createEvent = async (event) => {
  const { title, description, location, start_time, end_time, category_id, status, max_participants, created_by } = event;
  const [result] = await pool.query("INSERT INTO events (title, description, location, start_time, end_time, category_id, status, max_participants, created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)", [
    title,
    description,
    location,
    start_time,
    end_time,
    category_id,
    status,
    max_participants,
    created_by,
  ]);
  return result.insertId;
};

const updateEvent = async (id, event) => {
  const { title, description, location, start_time, end_time, category_id, status, max_participants } = event;
  const [result] = await pool.query("UPDATE events SET title = ?, description = ?, location = ?, start_time = ?, end_time = ?, category_id = ?, status = ?, max_participants = ? WHERE id = ?", [
    title,
    description,
    location,
    start_time,
    end_time,
    category_id,
    status,
    max_participants,
    id,
  ]);
  return result.affectedRows;
};

const deleteEvent = async (id) => {
  const [result] = await pool.query("DELETE FROM events WHERE id = ?", [id]);
  return result.affectedRows;
};

module.exports = {
  getAllEvents,
  getEventById,
  createEvent,
  updateEvent,
  deleteEvent,
};
