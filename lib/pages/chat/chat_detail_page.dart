import 'dart:async';
import 'package:flutter/material.dart';
import 'add_friend_page.dart';

class ChatDetailPage extends StatefulWidget {
  final String name;
  final String avatar;

  const ChatDetailPage({
    super.key,
    required this.name,
    required this.avatar,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _hasText = false;

  /// ===== GROUP =====
  List<Map<String, dynamic>> groupMembers = [];
  bool get isGroupChat => groupMembers.isNotEmpty;

  /// ===== RECORDING UI ONLY =====
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _timer;

  /// ===== MESSAGES =====
  final List<Map<String, dynamic>> messages = [
    {
      'isMe': false,
      'name': 'Emmy',
      'avatar': 'assets/images/avatars/pena.png',
      'text': 'hi, this is Emmy',
      'time': '10:30 AM',
    },
    {
      'isMe': false,
      'name': 'Emmy',
      'avatar': 'assets/images/avatars/pena.png',
      'text':
          'It is a long established fact that a reader will be distracted',
      'time': '10:30 AM',
    },
    {
      'isMe': true,
      'text': "as opposed to using 'Content here'",
      'time': '10:31 AM',
    },
    {
      'isMe': false,
      'name': 'Gil Hajoon',
      'avatar': 'assets/images/avatars/gil.png',
      'text': 'It is a long established fact',
      'time': '10:30 AM',
    },
  ];

  /// ===== SEND TEXT =====
  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        'isMe': true,
        'text': _controller.text.trim(),
        'time': 'Now',
      });
      _controller.clear();
      _hasText = false;
    });

    _scrollToBottom();
  }

  /// ===== RECORD UI =====
  void _startRecordingUI() {
    setState(() {
      _isRecording = true;
      _recordSeconds = 0;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _recordSeconds++);
    });
  }

  void _cancelRecording() {
    _timer?.cancel();
    setState(() => _isRecording = false);
  }

  void _sendVoiceMessage() {
    _timer?.cancel();

    setState(() {
      _isRecording = false;
      messages.add({
        'isMe': true,
        'audio': true,
        'time': _formatTime(_recordSeconds),
      });
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(
          _scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  String _formatTime(int seconds) {
    final min = seconds ~/ 60;
    final sec = seconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 251, 251),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _buildDate(),
          const SizedBox(height: 12),
          _buildMessages(),
          _buildInputBar(),
        ],
      ),
    );
  }

  // ================= APP BAR =================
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
              backgroundImage:
                  AssetImage(groupMembers[index]['avatar']),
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

        if (result != null && result is List) {
          setState(() {
            groupMembers = List<Map<String, dynamic>>.from(result);
          });
        }
      },
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Color(0xFFF2F2F2),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add,
            color: Color(0xFF00CEA6), size: 20),
      ),
    );
  }

  // ================= DATE =================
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

  // ================= MESSAGES =================
  Widget _buildMessages() {
    return Expanded(
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final msg = messages[index];
          final bool isMe = msg['isMe'];

          // ===== VOICE MESSAGE =====
          if (msg.containsKey('audio')) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                mainAxisAlignment:
                    isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00CEA6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min, // ⭐ CHỐT LỖI FULL WIDTH
                      children: [
                        const Icon(Icons.mic,
                            color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          msg['time'],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          // ===== TEXT MESSAGE =====
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment:
                  isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                // ===== AVATAR =====
                if (!isMe)
                  Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage(
                        isGroupChat
                            ? msg['avatar']
                            : widget.avatar,
                      ),
                    ),
                  ),

                Column(
                  crossAxisAlignment:
                      isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    if (isGroupChat && !isMe)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          msg['name'],
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      constraints:
                          const BoxConstraints(maxWidth: 240),
                      decoration: BoxDecoration(
                        color: isMe
                            ? const Color(0xFF00CEA6)
                            : const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        msg['text'],
                        style: TextStyle(
                          color: isMe ? Colors.white : Colors.black,
                        ),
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

  // ================= INPUT =================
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
          // ===== ICON ẢNH =====
          IconButton(
            icon: const Icon(Icons.image_outlined, color: Colors.grey),
            onPressed: () {
              // TODO: mở gallery
              debugPrint('Pick image');
            },
          ),

          // ===== ICON MIC =====
          IconButton(
            icon: const Icon(Icons.mic, color: Colors.grey),
            onPressed: _startRecordingUI,
          ),

          // ===== TEXT FIELD =====
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: (v) =>
                  setState(() => _hasText = v.trim().isNotEmpty),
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

          // ===== SEND =====
          if (_hasText)
            IconButton(
              icon: const Icon(Icons.send,
                  color: Color(0xFF00CEA6)),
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
          _formatTime(_recordSeconds),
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
                child: const Icon(
                  Icons.mic,
                  color: Color(0xFF00CEA6),
                  size: 30,
                ),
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
                  child: const Icon(Icons.send,
                      color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}