const mongoose = require('mongoose');

const TripSchema = new mongoose.Schema({
  _id: { type: String, required: true },
  userId: { type: String, required: true },
  title: { type: String, required: true },
  location: { type: String, required: true },
  startDate: { type: Date, required: true },
  endDate: { type: Date, required: true },
  time: { type: String, default: '13:00 - 15:00' },
  guideId: { type: String, required: true },
  guideName: { type: String, required: true },
  guideAvatar: { type: String, required: true },
  image: { type: String, required: true },
  status: { type: String, enum: ['current', 'next', 'past', 'wishlist'], default: 'current' },
  createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Trip', TripSchema);