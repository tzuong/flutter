import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 251, 251),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// ================= HEADER =================
Stack(
  clipBehavior: Clip.none,
  children: [
    // ===== BANNER =====
    Container(
      height: 220,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/images/profile/profile_banner.png',
          ),
          fit: BoxFit.cover,
        ),
      ),
    ),

    // ===== SETTINGS ICON =====
    const Positioned(
      top: 40,
      right: 20,
      child: Icon(
        Icons.settings_outlined,
        color: Colors.white,
        size: 22,
      ),
    ),

    // ===== CAMERA ICON BANNER =====
    const Positioned(
      top: 150,
      right: 20,
      child: Icon(
        Icons.camera_alt,
        color: Colors.white,
        size: 22,
      ),
    ),

    // ===== WHITE INFO (NẰM DƯỚI AVATAR) =====
    Positioned(
      left: 0,
      right: 0,
      bottom: -72, // 🔥 THẤP HƠN AVATAR
      child: Container(
        padding: const EdgeInsets.fromLTRB(128, 20, 16, 20),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Yoo Jin',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'yoojin@gmail.com',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    ),

    // ===== AVATAR (LUÔN NỔI TRÊN) =====
    Positioned(
      left: 16,
      bottom: -40, // 🔥 CAO HƠN INFO
      child: Stack(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: Color.fromARGB(255, 251, 251, 251),
            child: CircleAvatar(
              radius: 44,
              backgroundImage: const AssetImage(
                'assets/images/profile/avatar_yoojin.png',
              ),
            ),
          ),
          Positioned(
  bottom: -6, // 🔥 nhô nhẹ xuống dưới avatar
  left: 0,
  right: 0, // 👉 center theo chiều ngang
  child: Align(
    alignment: Alignment.bottomCenter,
    child: Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25), // 🔥 đậm hơn
        blurRadius: 8,                          // 🔥 mịn
        spreadRadius: 1,                        // 🔥 nổi lên
        offset: const Offset(0, 3),             // 🔥 đổ xuống dưới
          ),
        ],
      ),
      child: const Icon(
        Icons.camera_alt,
        size: 16,
        color: Color(0xFF00CEA6),
      ),
    ),
  ),
),

        ],
      ),
    ),
  ],
),

const SizedBox(height: 120), // 🔥 ĐỦ CHỖ CHO INFO + AVATAR



            // ================= MY PHOTOS =================
            _sectionTitle('My Photos'),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: _ImageItem(
                          'assets/images/photos/photo_1_pool.png',
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: _ImageItem(
                          'assets/images/photos/photo_2_pagoda.png',
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: _ImageItem(
                          'assets/images/photos/photo_3_tree.png',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const _ImageItem(
                    'assets/images/photos/photo_4_lantern.png',
                    height: 180,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= MY JOURNEYS =================
            _sectionTitle('My Journeys'),

            const SizedBox(height: 12),

            _JourneyGrid(
              title: 'A memory in Danang',
              location: 'Danang, Vietnam',
              date: 'Jan 20, 2020',
              leftImage: 'assets/images/journeys/danang/food.png',
              rightTop: 'assets/images/journeys/danang/church.png',
              rightBottom: 'assets/images/journeys/danang/pool.png',
            ),

            _JourneyGrid(
              title: 'Sapa in spring',
              location: 'Sapa, Vietnam',
              date: 'Jan 20, 2020',
              leftImage: 'assets/images/journeys/sapa/rice_field.png',
              rightTop: 'assets/images/journeys/sapa/church.png',
              rightBottom: 'assets/images/journeys/sapa/valley.png',
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}

// ================= IMAGE ITEM (NO RADIUS) =================
class _ImageItem extends StatelessWidget {
  final String image;
  final double height;

  const _ImageItem(this.image, {this.height = 110});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}

// ================= JOURNEY GRID =================
class _JourneyGrid extends StatelessWidget {
  final String title;
  final String location;
  final String date;
  final String leftImage;
  final String rightTop;
  final String rightBottom;

  const _JourneyGrid({
    required this.title,
    required this.location,
    required this.date,
    required this.leftImage,
    required this.rightTop,
    required this.rightBottom,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Image.asset(
                    leftImage,
                    height: 170,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Image.asset(
                        rightTop,
                        height: 81,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 8),
                      Image.asset(
                        rightBottom,
                        height: 81,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  size: 14,
                  color: Color(0xFF00CEA6),
                ),
                const SizedBox(width: 4),
                Text(
                  location,
                  style: const TextStyle(
                    color: Color(0xFF00CEA6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: const [
                    Icon(
                      Icons.favorite_border,
                      size: 16,
                      color: Color(0xFF00CEA6),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '234 Likes',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF00CEA6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
