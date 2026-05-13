const mongoose = require('mongoose');

const ExploreItemSchema = new mongoose.Schema({
  category: { 
    type: String, 
    enum: ['top_journey', 'best_guide', 'top_experience', 'featured_tour', 'travel_news'], 
    required: true 
  },
  title: String,
  subtitle: String,
  image: String,
  avatar: String,
  name: String,
  price: String,
  location: String,
  date: Date,
  duration: String,
  rating: Number,
  likes: Number,
  reviews: Number
});

module.exports = mongoose.model('ExploreItem', ExploreItemSchema);