// server.js
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const dotenv = require('dotenv');
const http = require('http');
const { Server } = require('socket.io');

dotenv.config();

const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: {
    origin: "*",
    methods: ["GET", "POST"]
  }
});

// Middleware
app.use(cors());
app.use(express.json());
app.use('/uploads', express.static('uploads'));

// Kết nối MongoDB
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log('MongoDB connected'))
  .catch(err => console.log(err));

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/profile', require('./routes/profile'));
app.use('/api/trips', require('./routes/trips'));
app.use('/api/explore', require('./routes/explore'));
app.use('/api/chats', require('./routes/chats'));
app.use('/api/friends', require('./routes/friends'));
app.use('/api/notifications', require('./routes/notifications'));

// Socket.io
io.on('connection', (socket) => {
  console.log('New client connected');

  socket.on('join chat', (chatId) => {
    socket.join(chatId);
  });

  socket.on('send message', async (data) => {
    // data = { chatId, senderId, text, type, voiceUrl }
    const message = await require('./models/Message').create(data);
    // Cập nhật lastMessage trong Chat
    await require('./models/Chat').findByIdAndUpdate(data.chatId, {
      lastMessage: data.text || 'Voice message',
      lastMessageTime: new Date()
    });
    io.to(data.chatId).emit('new message', message);
  });

  socket.on('disconnect', () => {
    console.log('Client disconnected');
  });
});

const PORT = process.env.PORT || 5000;
server.listen(PORT, () => console.log(`Server running on port ${PORT}`));