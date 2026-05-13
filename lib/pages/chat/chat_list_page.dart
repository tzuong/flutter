import 'package:flutter/material.dart';
import 'chat_detail_page.dart';
import '../../services/api_service.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  List<Map<String, dynamic>> chats = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadChats();
  }

  Future<void> loadChats() async {
    try {
      print('=== CALLING API /chats ===');
      final data = await ApiService.get('/chats');
      print('Raw API response: $data');
      
      final transformed = List<Map<String, dynamic>>.from(data).map((chat) {
        // Lấy id (quan trọng: phải có _id trong database)
        final id = chat['_id']?.toString() ?? '';
        print('Chat _id: $id');
        
        // Lấy tên từ participants
        String name = 'Unknown';
        if (chat['participants'] != null && chat['participants'] is List) {
          final participants = List<Map<String, dynamic>>.from(chat['participants']);
          // Tìm người khác (không phải user2)
          final other = participants.firstWhere(
            (p) => p['_id'] != 'user2',
            orElse: () => participants.isNotEmpty ? participants.first : {'name': 'Unknown'},
          );
          name = other['name']?.toString() ?? 'Unknown';
          print('Name extracted: $name');
        }
        
        // Lấy avatar tương tự
        String avatar = 'assets/images/avatars/default.png';
        if (chat['participants'] != null && chat['participants'] is List) {
          final participants = List<Map<String, dynamic>>.from(chat['participants']);
          final other = participants.firstWhere(
            (p) => p['_id'] != 'user2',
            orElse: () => participants.isNotEmpty ? participants.first : {'avatar': 'assets/images/avatars/default.png'},
          );
          avatar = other['avatar']?.toString() ?? 'assets/images/avatars/default.png';
        }
        
        return {
          'id': id,
          'name': name,
          'avatar': avatar,
          'lastMessage': chat['lastMessage']?.toString() ?? '',
          'lastMessageTime': _formatTime(chat['lastMessageTime']),
          'unreadCount': chat['unreadCount'] is Map 
              ? (chat['unreadCount']['user2'] ?? 0) 
              : (chat['unreadCount'] ?? 0),
        };
      }).toList();
      
      print('Transformed chats count: ${transformed.length}');
      print('Transformed chats: $transformed');
      
      setState(() {
        chats = transformed;
        isLoading = false;
      });
      
      if (transformed.isEmpty) {
        print('WARNING: No chats transformed. Check if MongoDB has _id field!');
      }
    } catch (e) {
      print('Lỗi khi tải danh sách chat: $e');
      setState(() {
        chats = _getMockChats();
        isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _getMockChats() => [
    {'id': 'chat_tuan', 'name': 'Tuan Tran', 'avatar': 'assets/images/avatars/tuan.png', 'lastMessage': "It's a beautiful place", 'lastMessageTime': '10:30AM', 'unreadCount': 0},
    {'id': 'chat_emmy', 'name': 'Emmy', 'avatar': 'assets/images/avatars/emmy.png', 'lastMessage': 'We can start at 8am', 'lastMessageTime': '9:41', 'unreadCount': 2},
    {'id': 'chat_khai', 'name': 'Khai Ho', 'avatar': 'assets/images/avatars/khai.png', 'lastMessage': 'See you tomorrow', 'lastMessageTime': '11:30AM', 'unreadCount': 0},
  ];

  String _formatTime(dynamic time) {
    if (time == null) return '';
    if (time is String) return time;
    try {
      final dt = DateTime.parse(time.toString());
      return '${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (e) { return ''; }
  }

  @override
  Widget build(BuildContext context) {
    final scale = (MediaQuery.of(context).size.width / 375).clamp(1.0, 1.2);
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Column(
        children: [
          _buildHeader(scale),
          _buildSearch(scale),
          Expanded(child: isLoading ? const Center(child: CircularProgressIndicator()) : _buildChatList(context, scale)),
        ],
      ),
    );
  }

  Widget _buildHeader(double scale) {
    return Stack(children: [
      Image.asset('assets/images/chat_header.png', height: 180, width: double.infinity, fit: BoxFit.cover),
      const Positioned(left: 16, bottom: 20, child: Text('Chat', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold))),
      Positioned(
        top: 40, right: 16,
        child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle), child: const Icon(Icons.search, color: Colors.white, size: 20)),
      ),
    ]);
  }

  Widget _buildSearch(double scale) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 34, decoration: BoxDecoration(color: const Color(0xFFF2F2F2), borderRadius: BorderRadius.circular(17)),
        child: TextField(decoration: InputDecoration(hintText: 'Search Chat', hintStyle: TextStyle(fontSize: 13 * scale), prefixIcon: const Icon(Icons.search, size: 18), border: InputBorder.none)),
      ),
    );
  }

  Widget _buildChatList(BuildContext context, double scale) {
    if (chats.isEmpty && !isLoading) {
      return const Center(child: Text('Không có cuộc trò chuyện nào'));
    }
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return InkWell(
          onTap: () {
            final chatId = chat['id']?.toString() ?? '';
            print('Navigating to chat: ${chat['name']}, ID: $chatId');
            if (chatId.isEmpty) return;
            Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailPage(
              chatId: chatId,
              name: chat['name']?.toString() ?? 'Unknown',
              avatar: chat['avatar']?.toString() ?? 'assets/images/avatars/default.png',
            )));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              ClipOval(child: Image.asset(chat['avatar']?.toString() ?? 'assets/images/avatars/default.png', width: 44, height: 44, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const CircleAvatar(child: Icon(Icons.person)))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(chat['name']?.toString() ?? 'Unknown', style: TextStyle(fontSize: 15 * scale, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(chat['lastMessage']?.toString() ?? '', style: TextStyle(fontSize: 13 * scale, color: Colors.grey), overflow: TextOverflow.ellipsis),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(chat['lastMessageTime']?.toString() ?? '', style: TextStyle(fontSize: 11 * scale, color: Colors.grey)),
                const SizedBox(height: 6),
                if ((chat['unreadCount'] ?? 0) > 0)
                  Container(width: 18, height: 18, alignment: Alignment.center, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    child: Text('${chat['unreadCount']}', style: const TextStyle(color: Colors.white, fontSize: 10))),
              ]),
            ]),
          ),
        );
      },
    );
  }
}