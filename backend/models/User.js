const mongoose = require('mongoose');

const UserSchema = new mongoose.Schema({
  _id: { type: String, required: true },
  name: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  avatar: { type: String, default: 'assets/images/profile/avatar_yoojin.png' },
  banner: { type: String, default: 'assets/images/profile/profile_banner.png' },
  photos: { type: Array, default: [] },
  journeys: { type: Array, default: [] },
  createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('User', UserSchema);