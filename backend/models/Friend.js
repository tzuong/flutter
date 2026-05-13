const mongoose = require('mongoose');

const FriendSchema = new mongoose.Schema({
  userId: { type: String, required: true },
  friendId: { type: String, required: true },
  status: { type: String, enum: ['pending', 'accepted', 'rejected'], default: 'pending' },
  createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Friend', FriendSchema);