import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'add_friend_page.dart';
import '../../services/api_service.dart';

class ChatDetailPage extends StatefulWidget {
  final String chatId;
  final String name;
  final String avatar;

  const ChatDetailPage({
    super.key,
    required this.chatId,
    required this.name,
    required this.avatar,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> with AutomaticKeepAliveClientMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = true;
  bool _hasText = false;
  String currentUserId = 'user2';

  /// ===== GROUP =====
  List<Map<String, dynamic>> groupMembers = [];
  bool get isGroupChat => groupMembers.isNotEmpty;

  /// ===== RECORDING =====
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _timer;
  final AudioRecorder _recorder = AudioRecorder();
  String? _recordingPath;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initRecorder();
    _loadGroupInfo().then((_) {
      _loadMessages();
    });
  }

  Future<void> _initRecorder() async {
    await _recorder.hasPermission();
  }

  Future<void> _loadGroupInfo() async {
    try {
      final chatInfo = await ApiService.get('/chats/${widget.chatId}');
      if (chatInfo['type'] == 'group') {
        setState(() {
          groupMembers = List<Map<String, dynamic>>.from(chatInfo['participants'] ?? []);
        });
      }
    } catch (e) {
      print('Lỗi tải group info: $e');
    }
  }

  Future<void> _loadMessages() async {
  setState(() {
    _isLoading = true;
  });

  try {
    final data = await ApiService.get(
      '/chats/${widget.chatId}/messages',
    );

    final List<Map<String, dynamic>> apiMessages =
        List<Map<String, dynamic>>.from(data);

    final bool isGroup =
        widget.chatId.startsWith('group_') || isGroupChat;

    final convertedMessages = apiMessages.map((msg) {
      final isMe = msg['senderId'] == currentUserId;

      String? senderName;

      if (isGroup) {
        senderName = _getSenderName(msg['senderId']);
      } else {
        senderName = isMe ? null : widget.name;
      }

      if (msg['type'] == 'voice') {
        return {
          'isMe': isMe,
          'audio': true,
          'time': _formatDuration(
            msg['text']
                    ?.replaceAll(RegExp(r'[^0-9]'), '') ??
                '0',
          ),
          'name':
              isGroup && !isMe ? senderName ?? '' : '',
        };
      } else {
        return {
          'isMe': isMe,
          'text': msg['text'] ?? '',
          'time': _formatTime(msg['timestamp']),
          'name':
              isGroup && !isMe ? senderName ?? '' : '',
          'avatar': isGroup && !isMe
              ? _getSenderAvatar(msg['senderId'])
              : (isMe ? '' : widget.avatar),
        };
      }
    }).toList();

    setState(() {
      _messages = convertedMessages;
      _isLoading = false;
    });

    _scrollToBottom();
  } catch (e) {
    print('Lỗi tải tin nhắn: $e');

    setState(() {
      _isLoading = false;
    });
  }
}

  String _getSenderName(String senderId) {
  final nameMap = {
    'user1': 'Tuan Tran',
    'user2': 'Yoo Jin',
    'user3': 'Emmy',
    'user4': 'Khai Ho',
    'user5': 'Pena Valdez',
    'user6': 'Gil Hajoon',
  };

  if (groupMembers.isNotEmpty) {
    try {
      final member = groupMembers.firstWhere(
        (m) => m['_id'] == senderId,
      );

      return member['name'] ?? 'Unknown';
    } catch (e) {
      return 'Unknown';
    }
  }

  return nameMap[senderId] ?? senderId;
}

 String _getSenderAvatar(String senderId) {
  final avatarMap = {
    'user1': 'assets/images/avatars/tuan.png',
    'user2': 'assets/images/profile/avatar_yoojin.png',
    'user3': 'assets/images/avatars/emmy.png',
    'user4': 'assets/images/avatars/khai.png',
    'user5': 'assets/images/avatars/pena.png',
    'user6': 'assets/images/avatars/gil.png',
  };

  if (groupMembers.isNotEmpty) {
    try {
      final member = groupMembers.firstWhere(
        (m) => m['_id'] == senderId,
      );

      return member['avatar'] ??
          'assets/images/avatars/default.png';
    } catch (e) {
      return 'assets/images/avatars/default.png';
    }
  }

  return avatarMap[senderId] ??
      'assets/images/avatars/default.png';
}

  Future<void> _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;
    final text = _controller.text.trim();
    try {
      await ApiService.post('/chats/${widget.chatId}/messages', {
        'text': text,
        'senderId': currentUserId,
      });
      _controller.clear();
      _hasText = false;
      await _loadMessages();
      _scrollToBottom();
    } catch (e) {
      print('Lỗi gửi tin nhắn: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gửi tin nhắn thất bại: $e')),
      );
    }
  }

  Future<void> _startRecording() async {
    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cần cấp quyền ghi âm')),
      );
      return;
    }
    
    try {
      final dir = await getTemporaryDirectory();
      _recordingPath = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: _recordingPath!,
      );
      _startRecordingUI();
    } catch (e) {
      print('Lỗi ghi âm: $e');
    }
  }

  void _startRecordingUI() {
    setState(() {
      _isRecording = true;
      _recordSeconds = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _recordSeconds++);
    });
  }

  Future<void> _cancelRecording() async {
    _timer?.cancel();
    await _recorder.stop();
    setState(() => _isRecording = false);
  }

  Future<void> _sendVoiceMessage() async {
    _timer?.cancel();
    await _recorder.stop();
    
    if (_recordingPath != null && await File(_recordingPath!).exists()) {
      try {
        final uploadResult = await ApiService.uploadFile('/chats/upload-voice', _recordingPath!, 'voice');
        final voiceUrl = uploadResult['voiceUrl'];
        
        await ApiService.post('/chats/${widget.chatId}/voice', {
          'voiceUrl': voiceUrl,
          'duration': _recordSeconds,
          'senderId': currentUserId,
        });
        
        setState(() => _isRecording = false);
        await _loadMessages();
        _scrollToBottom();
      } catch (e) {
        print('Lỗi gửi voice: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gửi voice thất bại: $e')),
        );
        setState(() => _isRecording = false);
      }
    } else {
      setState(() => _isRecording = false);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  String _formatTime(dynamic timestamp) {
    if (timestamp == null) return 'Now';
    try {
      final dt = DateTime.parse(timestamp.toString());
      return '${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return 'Now';
    }
  }

  String _formatDuration(String secondsStr) {
    final seconds = int.tryParse(secondsStr) ?? 0;
    final min = seconds ~/ 60;
    final sec = seconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  String _formatRecordTime(int seconds) {
    final min = seconds ~/ 60;
    final sec = seconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _recorder.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _buildDate(),
          const SizedBox(height: 12),
          _isLoading
              ? const Expanded(child: Center(child: CircularProgressIndicator()))
              : Expanded(child: _buildMessages()),
          _buildInputBar(),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      leading: const BackButton(color: Colors.black),
      centerTitle: true,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildAvatars(),
          const SizedBox(width: 8),
          Text(
            isGroupChat ? 'Group chat' : widget.name,
            style: const TextStyle(color: Colors.black),
          ),
          const SizedBox(width: 6),
          _buildAddButton(),
        ],
      ),
    );
  }

  Widget _buildAvatars() {
    if (!isGroupChat) {
      return CircleAvatar(
        radius: 18,
        backgroundImage: AssetImage(widget.avatar),
      );
    }
    return SizedBox(
      width: 60,
      height: 36,
      child: Stack(
        children: List.generate(
          groupMembers.length > 3 ? 3 : groupMembers.length,
          (index) => Positioned(
            left: index * 18,
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage(groupMembers[index]['avatar']),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddFriendPage()),
        );
        
        if (result != null && result is List && result.isNotEmpty) {
          final selectedFriends = List<Map<String, dynamic>>.from(result);
          await _createGroupChat(selectedFriends);
        }
      },
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Color(0xFFF2F2F2),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add, color: Color(0xFF00CEA6), size: 20),
      ),
    );
  }

  Future<void> _createGroupChat(List<Map<String, dynamic>> selectedFriends) async {
  try {
    final participants = [
      {'_id': currentUserId, 'name': 'Yoo Jin', 'avatar': 'assets/images/profile/avatar_yoojin.png'},
      ...selectedFriends.map((f) => {
        '_id': f['_id'],
        'name': f['name'],
        'avatar': f['avatar'],
      })
    ];
    
    final groupChat = {
      'type': 'group',
      'participants': participants,
      'groupName': 'Group ${participants.length} members',
      'lastMessage': '',
      'lastMessageTime': DateTime.now().toIso8601String(),
      'unreadCount': {}
    };
    
    final response = await ApiService.post('/chats/create-group', groupChat);
    
    if (response != null && response['_id'] != null) {
      final groupId = response['_id'];
      
      // 👇 THÊM TIN NHẮN MẪU CHO GROUP
      await _addSampleMessagesToGroup(groupId, participants);
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ChatDetailPage(
            chatId: groupId,
            name: response['groupName'] ?? 'Group Chat',
            avatar: 'assets/images/avatars/group.png',
          ),
        ),
      );
    }
  } catch (e) {
    print('Lỗi tạo group: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Tạo group thất bại: $e')),
    );
  }
}

// Thêm hàm tạo tin nhắn mẫu
Future<void> _addSampleMessagesToGroup(String groupId, List<Map<String, dynamic>> participants) async {
  final sampleMessages = [
    {'senderId': participants[1]['_id'], 'text': 'Chào mọi người!', 'delay': 0},
    {'senderId': participants[2]['_id'], 'text': 'Hello cả nhà!', 'delay': 1},
    {'senderId': participants[0]['_id'], 'text': 'Mình là ${participants[0]['name']} đây', 'delay': 2},
    {'senderId': participants[1]['_id'], 'text': 'Vui quá, có group mới', 'delay': 3},
  ];
  
  for (var msg in sampleMessages) {
    await Future.delayed(Duration(seconds: msg['delay']));
    try {
      await ApiService.post('/chats/$groupId/messages', {
        'text': msg['text'],
        'senderId': msg['senderId'],
      });
    } catch (e) {
      print('Lỗi tạo tin nhắn mẫu: $e');
    }
  }
}

  Widget _buildDate() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Jan 28, 2020',
        style: TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }

  Widget _buildMessages() {
    if (_messages.isEmpty && !_isLoading) {
      return RefreshIndicator(
        onRefresh: _loadMessages,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat_bubble_outline, size: 48, color: Colors.grey),
                SizedBox(height: 8),
                Text('No messages yet', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
      );
    }
    
    return RefreshIndicator(
      onRefresh: _loadMessages,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final msg = _messages[index];
          final bool isMe = msg['isMe'] ?? false;

          if (msg.containsKey('audio')) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00CEA6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.mic, color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Text(msg['time'], style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                if (!isMe)
                  Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage(
                        isGroupChat ? (msg['avatar'] ?? widget.avatar) : widget.avatar,
                      ),
                    ),
                  ),
                Column(
                  crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    if (isGroupChat && !isMe)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          msg['name'] ?? '',
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: const BoxConstraints(maxWidth: 240),
                      decoration: BoxDecoration(
                        color: isMe ? const Color(0xFF00CEA6) : const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        msg['text'] ?? '',
                        style: TextStyle(color: isMe ? Colors.white : Colors.black),
                      ),
                    ),
                    if (msg['time'] != null && !isGroupChat && !isMe)
                      Padding(
                        padding: const EdgeInsets.only(top: 2, left: 8),
                        child: Text(
                          msg['time'],
                          style: const TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: _isRecording ? _recordingBar() : _normalInputBar(),
      ),
    );
  }

  Widget _normalInputBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.image_outlined, color: Colors.grey),
            onPressed: () => debugPrint('Pick image'),
          ),
          IconButton(
            icon: const Icon(Icons.mic, color: Colors.grey),
            onPressed: _startRecording,
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: (v) => setState(() => _hasText = v.trim().isNotEmpty),
              decoration: InputDecoration(
                hintText: 'Type message',
                filled: true,
                fillColor: const Color(0xFFF4F4F4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          if (_hasText)
            IconButton(
              icon: const Icon(Icons.send, color: Color(0xFF00CEA6)),
              onPressed: _sendMessage,
            ),
        ],
      ),
    );
  }

  Widget _recordingBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _formatRecordTime(_recordSeconds),
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: _cancelRecording,
                child: const Icon(Icons.close, size: 28),
              ),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.15),
                    ),
                  ],
                ),
                child: const Icon(Icons.mic, color: Color(0xFF00CEA6), size: 30),
              ),
              GestureDetector(
                onTap: _sendVoiceMessage,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00CEA6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}