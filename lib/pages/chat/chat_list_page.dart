import 'package:flutter/material.dart';
import 'chat_detail_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

final List<Map<String, dynamic>> chats = const [
  {
    'name': 'Tuan Tran',
    'message': "It's a beautiful place",
    'time': '10:30 AM',
    'avatar': 'assets/images/avatars/tuan.png', // ✅ sửa
    'unread': 0,
  },
  {
    'name': 'Emmy',
    'message': 'We can start at 8am',
    'time': '10:30 AM',
    'avatar': 'assets/images/avatars/emmy.png', // ✅ sửa
    'unread': 2,
  },
  {
    'name': 'Khai Ho',
    'message': 'See you tomorrow',
    'time': '11:30 AM',
    'avatar': 'assets/images/avatars/khai.png', // ✅ sửa
    'unread': 0,
  },
];



  @override
  Widget build(BuildContext context) {
    final scale =
        (MediaQuery.of(context).size.width / 375).clamp(1.0, 1.2);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 251, 251),
      body: Column(
        children: [
          _buildHeader(scale),
          _buildSearch(scale),
          Expanded(child: _buildChatList(context, scale)),
        ],
      ),
    );
  }

  // ================= HEADER =================
Widget _buildHeader(double scale) {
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
          'Chat',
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

  // ================= SEARCH =================
  Widget _buildSearch(double scale) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 34,
        decoration: BoxDecoration(
          color: const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(17),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search Chat',
            hintStyle: TextStyle(fontSize: 13 * scale),
            prefixIcon: const Icon(Icons.search, size: 18),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  // ================= CHAT LIST =================
  Widget _buildChatList(BuildContext context, double scale) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatDetailPage(
                  name: chat['name'],
                  avatar: chat['avatar'],
                ),
              ),
            );
          },
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    chat['avatar'],
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat['name'],
                        style: TextStyle(
                          fontSize: 15 * scale,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        chat['message'],
                        style: TextStyle(
                          fontSize: 13 * scale,
                          color: Colors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      chat['time'],
                      style: TextStyle(
                        fontSize: 11 * scale,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (chat['unread'] > 0)
                      Container(
                        width: 18,
                        height: 18,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${chat['unread']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
