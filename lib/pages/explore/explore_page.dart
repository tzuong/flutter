import 'package:flutter/material.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 251, 251),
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
                // 🔥 TOP JOURNEYS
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
                    children: const [
                      _JourneyCard(
                        image: 'assets/images/explore/top journey/bana.png',
                        title: 'Da Nang - Ba Na - Hoi An',
                        price: '\$400.00',
                      ),
                      SizedBox(width: 12),
                      _JourneyCard(
                        image: 'assets/images/explore/top journey/thailan.png',
                        title: 'Thailand',
                        price: '\$600.00',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔥 BEST GUIDES
                const _BestGuides(),

                const SizedBox(height: 20),

                // 🔥 TOP EXPERIENCES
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
                    children: const [
                      _ExperienceCard(
                        image: 'assets/images/explore/top experiences/hoian.jpg',
                        avatar: 'assets/images/explore/best guides/tuantran.jpg',
                        name: 'Tuan Tran',
                        title: '2 Hour Bicycle Tour exploring Hoian',
                        location: 'Hoian, Vietnam',
                      ),
                      SizedBox(width: 16),
                      _ExperienceCard(
                        image: 'assets/images/explore/top experiences/banahill.png',
                        avatar: 'assets/images/explore/best guides/linhho.jpg',
                        name: 'Linh Hana',
                        title: '1 day at Bana Hill',
                        location: 'Bana, Vietnam',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔥 FEATURED TOURS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

                const _FeaturedTours(),

                const SizedBox(height: 20),

                // 🔥 TRAVEL NEWS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

                const _TravelNews(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    ),

    // 🔥 SEARCH BOX ĐÈ LÊN HEADER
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

        const Positioned(
          right: 16,
          top: 40,
          child: Row(
            children: [
              Icon(Icons.location_on, color: Colors.white, size: 20),
              SizedBox(width: 5),
              Text(
                'Da Nang',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        Positioned(
  right: 16,
  bottom: 20,
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const Icon(
        Icons.cloud_queue,
        size: 45,
        color: Colors.white,
      ),

      const SizedBox(width: 6),

      const Text(
        '26°C',
        style: TextStyle(
          fontSize: 45,        // 🔥 to rõ ràng
          //fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ],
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color.fromARGB(0, 255, 255, 255)),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // độ đậm bóng
              blurRadius: 10, // độ mờ
              spreadRadius: 2, // độ lan
              offset: Offset(0, 4), // vị trí bóng (x, y)
            ),
          ],
        ),

        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Hi, where do you want to explore?',
            prefixIcon: Icon(Icons.search),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// TOP JOURNEYS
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
        borderRadius: BorderRadius.circular(12),
        color: Colors.white, // ⚠️ phải có nền thì shadow mới đẹp

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  image,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.bookmark_border,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),

              Positioned(
                left: 7,
                bottom: 7,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.star, color: Color(0xFFFFC400), size: 12),
                      Icon(Icons.star, color: Color(0xFFFFC400), size: 12),
                      Icon(Icons.star, color: Color(0xFFFFC400), size: 12),
                      Icon(Icons.star, color: Color(0xFFFFC400), size: 12),
                      Icon(Icons.star, color: Color(0xFFFFC400), size: 12),
                      SizedBox(width: 8),
                      Text(
                        '1247 likes',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),

                const Row(
                  children: [
                    Icon(Icons.calendar_today, size: 12),
                    SizedBox(width: 4),
                    Text('Jan 30, 2020', style: TextStyle(fontSize: 11)),
                  ],
                ),

                const SizedBox(height: 4),

                const Row(
                  children: [
                    Icon(Icons.access_time, size: 12),
                    SizedBox(width: 4),
                    Text('3 days', style: TextStyle(fontSize: 11)),
                  ],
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
  const _BestGuides();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Best Guides',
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

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 1,
          crossAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: const [
            _GuideCard(
              image: 'assets/images/explore/best guides/tuantran.jpg',
              name: 'Tuan Tran',
              location: 'Danang, Vietnam',
            ),
            _GuideCard(
              image: 'assets/images/explore/best guides/emmy2.png',
              name: 'Emmy',
              location: 'Hanoi, Vietnam',
            ),
            _GuideCard(
              image: 'assets/images/explore/best guides/linhho.jpg',
              name: 'Linh Hana',
              location: 'Danang, Vietnam',
            ),
            _GuideCard(
              image: 'assets/images/explore/best guides/khaiho.jpg',
              name: 'Khai Ho',
              location: 'Ho Chi Minh, Vietnam',
            ),
          ],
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                image,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 8,
              bottom: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      Icon(Icons.star, color: Colors.orange, size: 14),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    '127 Reviews',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Row(
          children: [
            const Icon(Icons.location_on,
                size: 14, color: Color(0xFF00CEA6)),
            const SizedBox(width: 4),
            Text(
              location,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF00CEA6),
              ),
            ),
          ],
        ),
      ],
    );
  }
}


//experience//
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              
              // 👇 THÊM SHADOW Ở ĐÂY
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    image,
                    height: 180,
                    width: 240,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Positioned(
                bottom: 12,
                left: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF00C2A8),
                      ),
                      child: CircleAvatar(
                        radius: 32,
                        backgroundImage: AssetImage(avatar),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00C2A8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 50),

          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              const Icon(Icons.location_on,
                  size: 16, color: Color(0xFF00C2A8)),
              const SizedBox(width: 4),
              Text(
                location,
                style: const TextStyle(
                  color: Color(0xFF00C2A8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//featured tours//
class _FeaturedTours extends StatelessWidget {
  const _FeaturedTours();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _FeaturedCard(
          image: 'assets/images/explore/featured tours/bannerdanang.jpg',
          title: 'Da Nang - Ba Na - Hoi An',
          price: '\$400.00',
        ),
        SizedBox(height: 16),
        _FeaturedCard(
          image: 'assets/images/explore/featured tours/sydney.png',
          title: 'Melbourne - Sydney',
          price: '\$600.00',
        ),
        SizedBox(height: 16),
        _FeaturedCard(
          image: 'assets/images/explore/featured tours/hanoi.jpg',
          title: 'Hanoi - Ha Long Bay',
          price: '\$300.00',
        ),
      ],
    );
  }
}
class _FeaturedCard extends StatefulWidget {
  final String image;
  final String title;
  final String price;

  const _FeaturedCard({
    required this.image,
    required this.title,
    required this.price,
  });
    @override
    State<_FeaturedCard> createState() => _FeaturedCardState();
  }

  class _FeaturedCardState extends State<_FeaturedCard> {
    bool isLiked = false;
    bool isSaved = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(14)),
                child: Image.asset(
                  widget.image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    //color: Colors.black.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isSaved = !isSaved;
                      });
                    },
                    child: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: isSaved ? const Color.fromARGB(255, 255, 255, 255) : Colors.white,
                      size: 18,
                    ),
                  ),

                ),
              ),



              Positioned(
                left: 10,
                bottom: 10,
                child: Row(
                  children: const [
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    SizedBox(width: 6),
                    Text(
                      '1247 likes',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    )
                  ],
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Text(
        widget.title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),

    GestureDetector(
      onTap: () {
        setState(() {
          isLiked = !isLiked;
        });
      },
      child: Icon(
        isLiked ? Icons.favorite : Icons.favorite_border,
        color: isLiked ? const Color(0xFF00CEA6) : Color(0xFF00CEA6),
        size: 20,
      ),
    ),
  ],
),

                const SizedBox(height: 6),

                const Row(
                  children: [
                    Icon(Icons.calendar_today, size: 12),
                    SizedBox(width: 4),
                    Text('Jan 30, 2020', style: TextStyle(fontSize: 11)),
                  ],
                ),

                const SizedBox(height: 4),

                const Row(
                  children: [
                    Icon(Icons.access_time, size: 12),
                    SizedBox(width: 4),
                    Text('3 days', style: TextStyle(fontSize: 11)),
                  ],
                ),

                const SizedBox(height: 8),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    widget.price,
                    style: const TextStyle(
                      color: Color(0xFF00CEA6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
//////////////////////////////////////////////////
// TRAVEL NEWS
//////////////////////////////////////////////////

class _TravelNews extends StatelessWidget {
  const _TravelNews();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _NewsCard(
          title: 'New Destination in Danang City',
          date: 'Feb 5, 2020',
          image: 'assets/images/explore/travel news/danangcity.jpg',
        ),
        SizedBox(height: 16),
        _NewsCard(
          title: '\$1 Flight Ticket',
          date: 'Feb 5, 2020',
          image: 'assets/images/explore/travel news/flight.png',
        ),
        SizedBox(height: 16),
        _NewsCard(
          title: 'Visit Korea in this Tet Holiday',
          date: 'Jan 26, 2020',
          image: 'assets/images/explore/travel news/korea.png',
        ),
      ],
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          date,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 8),

        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            image,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
