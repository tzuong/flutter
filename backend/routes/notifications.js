const express = require('express');
// const auth = require('../middleware/auth'); // TẠM THỜI COMMENT
const Notification = require('../models/Notification');
const router = express.Router();

// Lấy danh sách thông báo của user (tạm bỏ auth)
router.get('/', async (req, res) => {
  try {
    const currentUserId = 'user2'; // hardcode tạm
    const notifications = await Notification.find({ userId: currentUserId })
      .sort('-createdAt');
    res.json(notifications);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Đánh dấu đã đọc (tạm bỏ auth)
router.put('/:id/read', async (req, res) => {
  try {
    const notification = await Notification.findByIdAndUpdate(
      req.params.id,
      { read: true },
      { new: true }
    );
    res.json(notification);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Gửi review (tạm bỏ auth)
router.post('/review', async (req, res) => {
  const { guideId, tripId, rating, comment } = req.body;
  try {
    const notification = new Notification({
      userId: guideId,
      type: 'review_request',
      body: `You received a ${rating}⭐ review from user`,
      data: { tripId, rating, comment },
      read: false
    });
    await notification.save();
    res.status(201).json({ msg: 'Review submitted' });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;