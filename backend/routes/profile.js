const express = require('express');
// const auth = require('../middleware/auth'); // 👈 COMMENT DÒNG NÀY
const User = require('../models/User');
const upload = require('../middleware/upload');
const router = express.Router();

// Lấy thông tin profile (bỏ auth)
router.get('/', async (req, res) => {
  try {
    const currentUserId = 'user2'; // hardcode tạm
    const user = await User.findById(currentUserId);
    if (!user) return res.status(404).json({ msg: 'User not found' });
    res.json(user);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Cập nhật profile (bỏ auth)
router.put('/', async (req, res) => {
  try {
    const currentUserId = 'user2';
    const { name, email, avatar, banner } = req.body;
    const user = await User.findByIdAndUpdate(
      currentUserId,
      { name, email, avatar, banner },
      { new: true }
    );
    res.json(user);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Upload avatar (bỏ auth)
router.post('/upload-avatar', upload.single('avatar'), async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ msg: 'No file uploaded' });
    const avatarUrl = `/uploads/${req.file.filename}`;
    const currentUserId = 'user2';
    await User.findByIdAndUpdate(currentUserId, { avatar: avatarUrl });
    res.json({ avatarUrl });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Upload banner (bỏ auth)
router.post('/upload-banner', upload.single('banner'), async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ msg: 'No file uploaded' });
    const bannerUrl = `/uploads/${req.file.filename}`;
    const currentUserId = 'user2';
    await User.findByIdAndUpdate(currentUserId, { banner: bannerUrl });
    res.json({ bannerUrl });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Thêm ảnh vào My Photos (bỏ auth)
router.post('/add-photo', upload.single('photo'), async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ msg: 'No file uploaded' });
    const photoUrl = `/uploads/${req.file.filename}`;
    const currentUserId = 'user2';
    const user = await User.findById(currentUserId);
    user.photos.push(photoUrl);
    await user.save();
    res.json({ photos: user.photos });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Lấy danh sách journeys (bỏ auth)
router.get('/journeys', async (req, res) => {
  try {
    const currentUserId = 'user2';
    const user = await User.findById(currentUserId);
    res.json(user.journeys || []);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;