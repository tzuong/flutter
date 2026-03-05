import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 251, 251),
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                _NotificationItem(
                  avatar: 'assets/images/avatars/tuan.png',
                  text:
                      'Tuan Tran accepted your request for the trip in Danang, Vietnam on Jan 20, 2020',
                  date: 'Jan 16',
                  iconColor: Color.fromARGB(255, 78, 180, 81),
                  icon: Icons.location_on_outlined,
                  
                ),
                Divider(),

                _NotificationItem(
                  avatar: 'assets/images/avatars/emmy.png',
                  text:
                      'Emmy sent you an offer for the trip in Ho Chi Minh, Vietnam on Feb 12, 2020',
                      
                  date: 'Jan 16',
                  iconColor: Color.fromARGB(255, 255, 208, 0),
                  icon: Icons.description_outlined,
                  isBold: true,
                ),
                Divider(),

                _NotificationItemWithButton(),
              ],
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
            child: const Icon(Icons.search, color: Colors.white, size: 20),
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
  final bool isBold; // 👈 thêm dòng này

  const _NotificationItem({
    required this.avatar,
    required this.text,
    required this.date,
    required this.iconColor,
    required this.icon,
    this.isBold = false, // 👈 mặc định false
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
                child: Icon(icon, size: 12, color: Colors.white),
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
                  fontWeight: isBold
                      ? FontWeight.w600
                      : FontWeight.normal, // 👈 chỗ quan trọng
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
  const _NotificationItemWithButton();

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
                    child: const Icon(Icons.edit_outlined, size: 12, color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Thanks! Your trip in Danang, Vietnam on Jan 20, 2020 has been finished. Please leave a review for the guide Tuan Tran.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Jan 24',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // BUTTON
        Align(
          alignment: Alignment.centerLeft,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00CEA6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () {},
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
