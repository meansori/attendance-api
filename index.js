const express = require("express");
const cors = require("cors");
const authRoutes = require("./routes/authRoutes");
const eventRoutes = require("./routes/eventRoutes");
const attendanceRoutes = require("./routes/attendanceRoutes");

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Routes
app.use("/auth", authRoutes);
app.use("/events", eventRoutes);
app.use("/attendance", attendanceRoutes);

// Health check
app.get("/", (req, res) => {
  res.json({ message: "Attendance API is running" });
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
