const express = require('express');
const ExploreItem = require('../models/ExploreItem');
const router = express.Router();

// Lấy tất cả dữ liệu explore
router.get('/', async (req, res) => {
  try {
    const topJourneys = await ExploreItem.find({ category: 'top_journey' });
    const bestGuides = await ExploreItem.find({ category: 'best_guide' });
    const topExperiences = await ExploreItem.find({ category: 'top_experience' });
    const featuredTours = await ExploreItem.find({ category: 'featured_tour' });
    const travelNews = await ExploreItem.find({ category: 'travel_news' });
    
    res.json({
      topJourneys,
      bestGuides,
      topExperiences,
      featuredTours,
      travelNews
    });
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

// Search
router.get('/search', async (req, res) => {
  try {
    const { q } = req.query;
    const results = await ExploreItem.find({
      $or: [
        { title: { $regex: q, $options: 'i' } },
        { name: { $regex: q, $options: 'i' } },
        { location: { $regex: q, $options: 'i' } }
      ]
    });
    res.json(results);
  } catch (err) {
    res.status(500).json({ msg: err.message });
  }
});

module.exports = router;