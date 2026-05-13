const express = require('express');
const auth = require('../middleware/auth');
const Chat = require('../models/Chat');
const Message = require('../models/Message');
const upload = require('../middleware/upload');
const router = express.Router();

// Danh sách chat (chỉ lấy private chat)
router.get('/', async (req, res) => {
  try {
    const chats = await Chat.find({ type: 'private' }).sort('-lastMessageTime');
    res.json(chats);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Lấy tin nhắn của một chat
router.get('/:chatId/messages', async (req, res) => {
  try {
    const messages = await Message.find({ chatId: req.params.chatId }).sort('timestamp');
    res.json(messages);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Gửi tin nhắn text
router.post('/:chatId/messages', async (req, res) => {
  const { text } = req.body;
  if (!text) return res.status(400).json({ msg: 'Text is required' });
  try {
    const message = new Message({
      chatId: req.params.chatId,
      senderId: req.body.senderId || 'user2', // mặc định user2
      text: text,
      type: 'text'
    });
    await message.save();
    await Chat.findByIdAndUpdate(req.params.chatId, { 
      lastMessage: text, 
      lastMessageTime: new Date() 
    });
    res.status(201).json(message);
  } catch (err) {
    console.error('Error sending message:', err);
    res.status(500).json({ msg: err.message });
  }
});

// Gửi tin nhắn voice
router.post('/:chatId/voice', async (req, res) => {
  const { voiceUrl, duration } = req.body;
  if (!voiceUrl) return res.status(400).json({ msg: 'Voice URL is required' });
  try {
    const message = new Message({
      chatId: req.params.chatId,
      senderId: req.body.senderId || 'user2',
      voiceUrl: voiceUrl,
      type: 'voice',
      text: `Voice message (${duration || 0}s)`
    });
    await message.save();
    await Chat.findByIdAndUpdate(req.params.chatId, { 
      lastMessage: '🎤 Voice message', 
      lastMessageTime: new Date() 
    });
    res.status(201).json(message);
  } catch (err) {
    console.error('Error sending voice:', err);
    res.status(500).json({ msg: err.message });
  }
});

// Upload voice file
router.post('/upload-voice', upload.single('voice'), async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ msg: 'No file uploaded' });
    const voiceUrl = `/uploads/${req.file.filename}`;
    res.json({ voiceUrl, duration: req.body.duration || 0 });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Tạo group chat
router.post('/create-group', async (req, res) => {
  const { type, participants, groupName, lastMessage, lastMessageTime, unreadCount } = req.body;
  
  try {
    const groupId = `group_${Date.now()}`;
    const newGroup = new Chat({
      _id: groupId,
      type: type || 'group',
      participants: participants || [],
      groupName: groupName || 'Group Chat',
      groupAvatar: 'assets/images/avatars/group.png',
      lastMessage: lastMessage || '',
      lastMessageTime: lastMessageTime || new Date(),
      unreadCount: unreadCount || {}
    });
    
    await newGroup.save();
    res.status(201).json(newGroup);
  } catch (err) {
    console.error('Error creating group:', err);
    res.status(500).json({ msg: err.message });
  }
});

// Lấy thông tin một chat (cho group chat)
router.get('/:chatId', async (req, res) => {
  try {
    const chat = await Chat.findById(req.params.chatId);
    if (!chat) return res.status(404).json({ msg: 'Chat not found' });
    res.json(chat);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;