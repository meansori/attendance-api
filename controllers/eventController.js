const eventModel = require("../models/eventModel");

const getAllEvents = async (req, res) => {
  try {
    const events = await eventModel.getAllEvents();
    res.status(200).json(events);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const getEventById = async (req, res) => {
  try {
    const { id } = req.params;
    const event = await eventModel.getEventById(id);
    if (!event) {
      return res.status(404).json({ message: "Event not found" });
    }
    res.status(200).json(event);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const createEvent = async (req, res) => {
  try {
    const { title, description, location, start_time, end_time, category_id, status, max_participants } = req.body;
    const created_by = req.user.userId; // from JWT token

    const eventId = await eventModel.createEvent({
      title,
      description,
      location,
      start_time,
      end_time,
      category_id,
      status,
      max_participants,
      created_by,
    });

    res.status(201).json({ message: "Event created successfully", eventId });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const updateEvent = async (req, res) => {
  try {
    const { id } = req.params;
    const { title, description, location, start_time, end_time, category_id, status, max_participants } = req.body;

    const affectedRows = await eventModel.updateEvent(id, {
      title,
      description,
      location,
      start_time,
      end_time,
      category_id,
      status,
      max_participants,
    });

    if (affectedRows === 0) {
      return res.status(404).json({ message: "Event not found" });
    }

    res.status(200).json({ message: "Event updated successfully" });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const deleteEvent = async (req, res) => {
  try {
    const { id } = req.params;
    const affectedRows = await eventModel.deleteEvent(id);

    if (affectedRows === 0) {
      return res.status(404).json({ message: "Event not found" });
    }

    res.status(200).json({ message: "Event deleted successfully" });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

module.exports = {
  getAllEvents,
  getEventById,
  createEvent,
  updateEvent,
  deleteEvent,
};
