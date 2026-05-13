const mongoose = require('mongoose');

const ChatSchema = new mongoose.Schema({
  _id: { type: String, required: true },  // dùng string làm _id
  type: { type: String, enum: ['private', 'group'], default: 'private' },
  participants: { type: Array, default: [] },
  groupName: { type: String },
  groupAvatar: { type: String, default: 'assets/images/avatars/group.png' },
  lastMessage: { type: String, default: '' },
  lastMessageTime: { type: Date, default: Date.now },
  unreadCount: { type: Object, default: {} }
}, {
  _id: false
});

module.exports = mongoose.model('Chat', ChatSchema);