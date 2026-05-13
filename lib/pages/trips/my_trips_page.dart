import 'package:flutter/material.dart';
import 'dart:ui';
import '../../services/api_service.dart';

class MyTripsPage extends StatefulWidget {
  const MyTripsPage({super.key});

  @override
  State<MyTripsPage> createState() => _MyTripsPageState();
}

class _MyTripsPageState extends State<MyTripsPage> {
  String currentTab = 'current';
  List<dynamic> trips = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTrips();
  }

  Future<void> loadTrips() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data =
          await ApiService.get('/trips?status=$currentTab');

      setState(() {
        trips = data;
        isLoading = false;
      });
    } catch (e) {
      print('Lỗi tải trips: $e');

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> markAsFinished(String tripId) async {
    try {
      await ApiService.put(
        '/trips/$tripId/finish',
        {},
      );

      await loadTrips();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đã đánh dấu hoàn thành'),
        ),
      );
    } catch (e) {
      print('Lỗi đánh dấu: $e');
    }
  }

  Future<void> createNewTrip() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tính năng đang phát triển'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 56,
        height: 56,
        child: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: const Color(0xFF00CEA6),
          onPressed: createNewTrip,
          child: const Icon(
            Icons.add,
            size: 28,
            color: Colors.white,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const _Header(),

          _Tabs(
            currentTab: currentTab,
            onTabChanged: (value) async {
              setState(() {
                currentTab = value;
              });

              await loadTrips();
            },
          ),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _TripList(
                    trips: trips,
                    onMarkFinished: markAsFinished,
                  ),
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
  const _Header({super.key});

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
            'My Trips',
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
// TABS
//////////////////////////////////////////////////

class _Tabs extends StatelessWidget {
  final String currentTab;
  final Function(String) onTabChanged;

  const _Tabs({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'current',
      'next',
      'past',
      'wishlist',
    ];

    final labels = [
      'Current Trips',
      'Next Trips',
      'Past Trips',
      'Wish List',
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            4,
            (index) {
              return _TabItem(
                text: labels[index],
                active: currentTab == tabs[index],
                onTap: () => onTabChanged(
                  tabs[index],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _TabItem({
    super.key,
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: active
                ? const Color(0xFF00CEA6)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: active
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// TRIP LIST
//////////////////////////////////////////////////

class _TripList extends StatelessWidget {
  final List<dynamic> trips;
  final Function(String) onMarkFinished;

  const _TripList({
    super.key,
    required this.trips,
    required this.onMarkFinished,
  });

  @override
  Widget build(BuildContext context) {
    if (trips.isEmpty) {
      return const Center(
        child: Text('No trips yet'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final trip = trips[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _TripCard(
            trip: trip,
            onMarkFinished: () {
              onMarkFinished(
                trip['_id']?.toString() ?? '',
              );
            },
          ),
        );
      },
    );
  }
}

//////////////////////////////////////////////////
// TRIP CARD
//////////////////////////////////////////////////

class _TripCard extends StatelessWidget {
  final dynamic trip;
  final VoidCallback onMarkFinished;

  const _TripCard({
    super.key,
    required this.trip,
    required this.onMarkFinished,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCurrent =
        trip['status'] == 'current';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
            child: Stack(
              children: [
                Image.asset(
                  trip['image'] ??
                      'assets/images/caurong.jpg',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                if (isCurrent)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: GestureDetector(
                      onTap: onMarkFinished,
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white
                                  .withOpacity(0.30),
                              borderRadius:
                                  BorderRadius.circular(
                                      24),
                            ),
                            child: const Row(
                              mainAxisSize:
                                  MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.black,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Mark Finished',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight:
                                        FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                Positioned(
                  left: 12,
                  bottom: 12,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        trip['location'] ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  trip['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _formatDate(
                        trip['startDate'],
                      ),
                      style:
                          const TextStyle(fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      trip['time'] ?? '',
                      style:
                          const TextStyle(fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(
                      Icons.person,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      trip['guideName'] ?? '',
                      style:
                          const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic date) {
    if (date == null) return '';

    try {
      final dt = DateTime.parse(
        date.toString(),
      );

      return '${dt.day}/${dt.month}/${dt.year}';
    } catch (e) {
      return '';
    }
  }
}