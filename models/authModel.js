const pool = require("../config/db");

const findUserByEmail = async (email) => {
  const [rows] = await pool.query("SELECT * FROM users WHERE email = ?", [email]);
  return rows[0];
};

const createUser = async (user) => {
  const { full_name, email, password, role_id, participant_category_id } = user;
  const [result] = await pool.query("INSERT INTO users (full_name, email, password, role_id, participant_category_id) VALUES (?, ?, ?, ?, ?)", [
    full_name,
    email,
    password,
    role_id,
    participant_category_id,
  ]);
  return result.insertId;
};

module.exports = {
  findUserByEmail,
  createUser,
};
