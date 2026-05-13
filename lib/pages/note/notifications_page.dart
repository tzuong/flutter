import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  List<Map<String, dynamic>> notifications = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    try {
      final data = await ApiService.get('/notifications');

      setState(() {
        notifications = List<Map<String, dynamic>>.from(data);
        isLoading = false;
      });
    } catch (e) {
      print('Lỗi tải thông báo: $e');

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> leaveReview(
    String guideId,
    String tripId,
  ) async {
    try {
      await ApiService.post('/notifications/review', {
        'guideId': guideId,
        'tripId': tripId,
        'rating': 5,
        'comment': 'Great trip!',
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cảm ơn bạn đã đánh giá!'),
        ),
      );
    } catch (e) {
      print('Lỗi gửi review: $e');
    }
  }

  String _formatDate(String? isoString) {
    if (isoString == null) return '';

    try {
      final date = DateTime.parse(isoString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return '';
    }
  }

  String _getAvatar(String type) {
    switch (type) {
      case 'trip_accepted':
        return 'assets/images/avatars/tuan.png';

      case 'offer':
        return 'assets/images/avatars/emmy.png';

      default:
        return 'assets/images/logo.png';
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'trip_accepted':
        return const Color.fromARGB(255, 78, 180, 81);

      case 'offer':
        return const Color.fromARGB(255, 255, 208, 0);

      default:
        return const Color.fromARGB(255, 22, 135, 255);
    }
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'trip_accepted':
        return Icons.location_on_outlined;

      case 'offer':
        return Icons.description_outlined;

      default:
        return Icons.notifications;
    }
  }

  List<Widget> _buildNotificationItems() {
    List<Widget> items = [];

    for (int i = 0; i < notifications.length; i++) {
      final notif = notifications[i];

      if (notif['type'] == 'review_request') {
        items.add(
          _NotificationItemWithButton(
            text: notif['body'] ?? '',
            date: _formatDate(notif['createdAt']),
            onPressed: () {
              leaveReview(
                notif['guideId'] ?? '',
                notif['tripId'] ?? '',
              );
            },
          ),
        );
      } else {
        items.add(
          _NotificationItem(
            avatar: _getAvatar(notif['type'] ?? ''),
            text: notif['body'] ?? '',
            date: _formatDate(notif['createdAt']),
            iconColor: _getIconColor(notif['type'] ?? ''),
            icon: _getIcon(notif['type'] ?? ''),
            isBold: !(notif['read'] ?? false),
          ),
        );
      }

      if (i != notifications.length - 1) {
        items.add(const Divider());
      }
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 251, 251),
      body: Column(
        children: [
          const _Header(),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: _buildNotificationItems(),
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
            'Notifications',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Positioned(
          top: 40,
          right: 16,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////
// ITEM THƯỜNG
//////////////////////////////////////////////////

class _NotificationItem extends StatelessWidget {
  final String avatar;
  final String text;
  final String date;
  final Color iconColor;
  final IconData icon;
  final bool isBold;

  const _NotificationItem({
    required this.avatar,
    required this.text,
    required this.date,
    required this.iconColor,
    required this.icon,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage(avatar),
            ),

            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: iconColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      isBold ? FontWeight.w600 : FontWeight.normal,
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
            ],
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////
// ITEM CUỐI + BUTTON
//////////////////////////////////////////////////

class _NotificationItemWithButton extends StatelessWidget {
  final String text;
  final String date;
  final VoidCallback onPressed;

  const _NotificationItemWithButton({
    required this.text,
    required this.date,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage:
                      AssetImage('assets/images/logo.png'),
                ),

                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 22, 135, 255),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit_outlined,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 13,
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
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Align(
          alignment: Alignment.centerLeft,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00CEA6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: onPressed,
            child: const Text(
              'Leave Review',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),

        const Divider(),
      ],
    );
  }
}