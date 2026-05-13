const express = require('express');
// const auth = require('../middleware/auth'); // 👈 COMMENT DÒNG NÀY
const Trip = require('../models/Trip');
const router = express.Router();

// Lấy danh sách trips theo status (bỏ auth)
router.get('/', async (req, res) => {
  try {
    const currentUserId = 'user2'; // hardcode tạm
    const { status } = req.query;
    const filter = { userId: currentUserId };
    if (status && status !== 'all') {
      filter.status = status;
    }
    const trips = await Trip.find(filter).sort('-startDate');
    res.json(trips);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Lấy chi tiết một trip (bỏ auth)
router.get('/:id', async (req, res) => {
  try {
    const trip = await Trip.findById(req.params.id);
    if (!trip) return res.status(404).json({ msg: 'Trip not found' });
    res.json(trip);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Tạo trip mới (bỏ auth)
router.post('/', async (req, res) => {
  try {
    const currentUserId = 'user2';
    const tripId = `trip_${Date.now()}`;
    const newTrip = new Trip({
      _id: tripId,
      userId: currentUserId,
      ...req.body
    });
    await newTrip.save();
    res.status(201).json(newTrip);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Đánh dấu trip đã hoàn thành (bỏ auth)
router.put('/:id/finish', async (req, res) => {
  try {
    const trip = await Trip.findByIdAndUpdate(
      req.params.id,
      { status: 'past' },
      { new: true }
    );
    res.json(trip);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Cập nhật trip (bỏ auth)
router.put('/:id', async (req, res) => {
  try {
    const trip = await Trip.findByIdAndUpdate(
      req.params.id,
      req.body,
      { new: true }
    );
    res.json(trip);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Xóa trip (bỏ auth)
router.delete('/:id', async (req, res) => {
  try {
    await Trip.findByIdAndDelete(req.params.id);
    res.json({ msg: 'Trip deleted' });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;