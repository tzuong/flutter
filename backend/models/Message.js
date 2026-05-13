const mongoose = require('mongoose');

const MessageSchema = new mongoose.Schema({
  chatId: { type: String, required: true },
  senderId: { type: String, required: true },
  text: { type: String },
  type: { type: String, enum: ['text', 'voice'], default: 'text' },
  voiceUrl: { type: String },
  timestamp: { type: Date, default: Date.now },
  readBy: [{ type: String }]
});

module.exports = mongoose.model('Message', MessageSchema);