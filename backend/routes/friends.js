const express = require('express');
const Friend = require('../models/Friend');
const User = require('../models/User');
const router = express.Router();

// Lấy danh sách gợi ý bạn bè (chưa là bạn, không phải chính mình)
router.get('/suggestions', async (req, res) => {
  try {
    // Giả sử user hiện tại là user2 (Yoo Jin)
    const currentUserId = 'user2';
    
    // Lấy danh sách bạn bè đã có (đã chấp nhận hoặc đang chờ)
    const existingFriends = await Friend.find({
      $or: [{ userId: currentUserId }, { friendId: currentUserId }],
      status: 'accepted'
    });
    
    const friendIds = existingFriends.map(f => 
      f.userId === currentUserId ? f.friendId : f.userId
    );
    friendIds.push(currentUserId);
    
    // Lấy danh sách gợi ý (chưa là bạn)
    const suggestions = await User.find({ _id: { $nin: friendIds } }).limit(20);
    
    // Format lại cho phù hợp với UI
    const formatted = suggestions.map(user => ({
      _id: user._id,
      name: user.name,
      avatar: user.avatar || 'assets/images/avatars/default.png',
      selected: false
    }));
    
    res.json(formatted);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Gửi lời mời kết bạn
router.post('/request', async (req, res) => {
  const { friendId } = req.body;
  const currentUserId = 'user2';
  
  try {
    const existing = await Friend.findOne({
      userId: currentUserId,
      friendId: friendId
    });
    
    if (existing) {
      return res.status(400).json({ msg: 'Request already sent' });
    }
    
    const friendRequest = new Friend({
      userId: currentUserId,
      friendId: friendId,
      status: 'pending'
    });
    
    await friendRequest.save();
    res.status(201).json({ msg: 'Request sent', request: friendRequest });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Chấp nhận lời mời kết bạn
router.put('/accept/:requestId', async (req, res) => {
  const { requestId } = req.params;
  
  try {
    const request = await Friend.findById(requestId);
    if (!request) return res.status(404).json({ msg: 'Request not found' });
    
    request.status = 'accepted';
    await request.save();
    
    // Tạo chat private nếu chưa có
    const Chat = require('./../models/Chat');
    const existingChat = await Chat.findOne({
      type: 'private',
      participants: { $all: [request.userId, request.friendId] }
    });
    
    if (!existingChat) {
      const newChat = new Chat({
        _id: `chat_${request.userId}_${request.friendId}`,
        type: 'private',
        participants: [
          { _id: request.userId, name: 'User', avatar: '' },
          { _id: request.friendId, name: 'Friend', avatar: '' }
        ],
        lastMessage: '',
        lastMessageTime: new Date(),
        unreadCount: {}
      });
      await newChat.save();
    }
    
    res.json({ msg: 'Friend added' });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;