import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  Map<String, dynamic> exploreData = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadExploreData();
  }

  Future<void> loadExploreData() async {
    try {
      final data = await ApiService.get('/explore');

      setState(() {
        exploreData = data;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Lỗi tải explore: $e');

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFFBFBFB),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Stack(
        children: [
          Column(
            children: [
              const _Header(),

              const SizedBox(height: 40),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TOP JOURNEYS
                      const Text(
                        'Top Journeys',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        height: 260,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: _buildJourneys(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// BEST GUIDES
                      _BestGuides(
                        guides: exploreData['bestGuides'] ?? [],
                      ),

                      const SizedBox(height: 20),

                      /// TOP EXPERIENCES
                      const Text(
                        'Top Experiences',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        height: 300,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: _buildExperiences(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// FEATURED TOURS
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Featured Tours',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'SEE MORE',
                            style: TextStyle(
                              color: Color(0xFF00CEA6),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      _FeaturedTours(
                        tours: exploreData['featuredTours'] ?? [],
                      ),

                      const SizedBox(height: 20),

                      /// TRAVEL NEWS
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Travel News',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'SEE MORE',
                            style: TextStyle(
                              color: Color(0xFF00CEA6),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      _TravelNews(
                        news: exploreData['travelNews'] ?? [],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const Positioned(
            top: 160,
            left: 16,
            right: 16,
            child: _SearchBox(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildJourneys() {
    final journeys = exploreData['topJourneys'] ?? [];

    return journeys.map<Widget>((journey) {
      return Padding(
        padding: const EdgeInsets.only(right: 12),
        child: _JourneyCard(
          image: journey['image'] ?? '',
          title: journey['title'] ?? '',
          price: journey['price'] ?? '',
        ),
      );
    }).toList();
  }

  List<Widget> _buildExperiences() {
    final experiences = exploreData['topExperiences'] ?? [];

    return experiences.map<Widget>((exp) {
      return Padding(
        padding: const EdgeInsets.only(right: 16),
        child: _ExperienceCard(
          image: exp['image'] ?? '',
          avatar: exp['avatar'] ?? '',
          name: exp['name'] ?? '',
          title: exp['title'] ?? '',
          location: exp['location'] ?? '',
        ),
      );
    }).toList();
  }
}

//////////////////////////////////////////////////
// HEADER
//////////////////////////////////////////////////

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          'assets/images/chat_header.png',
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        const Positioned(
          left: 16,
          bottom: 20,
          child: Text(
            'Explore',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////
// SEARCH BOX
//////////////////////////////////////////////////

class _SearchBox extends StatelessWidget {
  const _SearchBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search...',
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// JOURNEY CARD
//////////////////////////////////////////////////

class _JourneyCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const _JourneyCard({
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(
              top: Radius.circular(14),
            ),
            child: Image.asset(
              image,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xFF00CEA6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// BEST GUIDES
//////////////////////////////////////////////////

class _BestGuides extends StatelessWidget {
  final List<dynamic> guides;

  const _BestGuides({
    required this.guides,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Best Guides',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
          children: guides.map<Widget>((guide) {
            return _GuideCard(
              image: guide['image'] ?? '',
              name: guide['name'] ?? '',
              location: guide['location'] ?? '',
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  final String image;
  final String name;
  final String location;

  const _GuideCard({
    required this.image,
    required this.name,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular(12),
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          location,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////
// EXPERIENCE CARD
//////////////////////////////////////////////////

class _ExperienceCard extends StatelessWidget {
  final String image;
  final String avatar;
  final String name;
  final String title;
  final String location;

  const _ExperienceCard({
    required this.image,
    required this.avatar,
    required this.name,
    required this.title,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                BorderRadius.circular(20),
            child: Image.asset(
              image,
              height: 180,
              width: 240,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            location,
            style: const TextStyle(
              color: Color(0xFF00CEA6),
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// FEATURED TOURS
//////////////////////////////////////////////////

class _FeaturedTours extends StatelessWidget {
  final List<dynamic> tours;

  const _FeaturedTours({
    required this.tours,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: tours.map<Widget>((tour) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _FeaturedCard(
            image: tour['image'] ?? '',
            title: tour['title'] ?? '',
            price: tour['price'] ?? '',
          ),
        );
      }).toList(),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const _FeaturedCard({
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(
              top: Radius.circular(14),
            ),
            child: Image.asset(
              image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xFF00CEA6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// TRAVEL NEWS
//////////////////////////////////////////////////

class _TravelNews extends StatelessWidget {
  final List<dynamic> news;

  const _TravelNews({
    required this.news,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: news.map<Widget>((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _NewsCard(
            title: item['title'] ?? '',
            date: item['date'] ?? '',
            image: item['image'] ?? '',
          ),
        );
      }).toList(),
    );
  }
}

class _NewsCard extends StatelessWidget {
  final String title;
  final String date;
  final String image;

  const _NewsCard({
    required this.title,
    required this.date,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius:
              BorderRadius.circular(14),
          child: Image.asset(
            image,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          date,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}