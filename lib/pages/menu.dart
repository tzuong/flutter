import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/note/notifications_page.dart';

import 'package:flutter_application_1/pages/chat/chat_list_page.dart';
import 'package:flutter_application_1/pages/profile/profile_page.dart';
import 'package:flutter_application_1/pages/trips/my_trips_page.dart';
import 'package:flutter_application_1/pages/explore/explore_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 4; // Profile active

  final List<Widget> _pages = [
  ExplorePage(), // ✅ đổi ở đây
  const MyTripsPage(),
  const ChatListPage(),
  const NotificationsPage(),
  const ProfilePage(),
];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedItemColor: const Color(0xFF00CEA6),
        unselectedItemColor: Colors.grey.shade400,
        showSelectedLabels: true,
        showUnselectedLabels: false,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        items:  [
          // 🧭 HOME
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explore',
          ),

          // 📍 LOCATION
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            activeIcon: Icon(Icons.location_on),
            label: 'My Trips',
          ),

          // 💬 CHAT
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),

          // 🔔 NOTIFICATION
          BottomNavigationBarItem(
            
  icon: Stack(
    children: [
      const Icon(Icons.notifications_none),
      Positioned(
        right: 0,
        top: 0,
        child: Container(
          padding: const EdgeInsets.all(0.1),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
          ),
          constraints: const BoxConstraints(
            minWidth: 16,
            minHeight: 16,
          ),
          child: const Text(
            '2',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ],
  ),

  activeIcon: Stack(
    children: [
      const Icon(Icons.notifications),
      Positioned(
        right: 0,
        top: 0,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
          ),
          constraints: const BoxConstraints(
            minWidth: 16,
            minHeight: 16,
          ),
          child: const Text(
            '2',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ],
  ),

  label: 'Notifications',
),


          // 👤 PROFILE
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
