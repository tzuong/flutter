import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class AddFriendPage extends StatefulWidget {
  const AddFriendPage({super.key});

  @override
  State<AddFriendPage> createState() => _AddFriendPageState();
}

class _AddFriendPageState extends State<AddFriendPage> {
  List<Map<String, dynamic>> friends = [];
  bool isLoading = true;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    loadSuggestions();
  }

  Future<void> loadSuggestions() async {
    try {
      final data = await ApiService.get('/friends/suggestions');
      setState(() {
        friends = List<Map<String, dynamic>>.from(data);
        isLoading = false;
      });
    } catch (e) {
      print('Lỗi tải gợi ý: $e');
      setState(() {
        friends = _getMockFriends();
        isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _getMockFriends() {
    return [
      {'_id': '1', 'name': 'Pena Valdez', 'avatar': 'assets/images/avatars/pena.png', 'selected': false},
      {'_id': '2', 'name': 'Gil Hajoon', 'avatar': 'assets/images/avatars/gil.png', 'selected': true},
      {'_id': '3', 'name': 'Fitzgerald', 'avatar': 'assets/images/avatars/fit.png', 'selected': false},
      {'_id': '4', 'name': 'KerriBarber', 'avatar': 'assets/images/avatars/kerri.png', 'selected': true},
      {'_id': '5', 'name': 'WhiteCastaneda', 'avatar': 'assets/images/avatars/white.png', 'selected': false},
    ];
  }

  List<Map<String, dynamic>> get filteredFriends {
    if (searchQuery.isEmpty) return friends;
    return friends.where((f) => 
      f['name'].toLowerCase().contains(searchQuery.toLowerCase())
    ).toList();
  }

  List<Map<String, dynamic>> get selectedFriends => 
      friends.where((f) => f['selected'] == true).toList();

  Future<void> addFriend(String friendId) async {
    try {
      await ApiService.post('/friends/request', {'friendId': friendId});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã gửi lời mời kết bạn')),
      );
    } catch (e) {
      print('Lỗi gửi lời mời: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        centerTitle: true,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Add Friends',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: selectedFriends.isEmpty
                ? null
                : () {
                    Navigator.pop(context, selectedFriends);
                  },
            child: Text(
              'DONE',
              style: TextStyle(
                color: selectedFriends.isEmpty ? Colors.grey : const Color(0xFF00CEA6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Search
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: 'Search Friend',
                        prefixIcon: Icon(Icons.search, size: 18),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Selected friends row
                if (selectedFriends.isNotEmpty)
                  SizedBox(
                    height: 70,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: selectedFriends.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final friend = selectedFriends[index];
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundImage: AssetImage(friend['avatar']),
                            ),
                            Positioned(
                              top: -4,
                              right: -4,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    final originalFriend = friends.firstWhere(
                                      (f) => f['_id'] == friend['_id']
                                    );
                                    originalFriend['selected'] = false;
                                  });
                                },
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  decoration: const BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                
                if (selectedFriends.isNotEmpty) const Divider(),
                
                // Friend list
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredFriends.length,
                    itemBuilder: (context, index) {
                      final friend = filteredFriends[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(friend['avatar']),
                        ),
                        title: Text(
                          friend['name'],
                          style: const TextStyle(fontSize: 14),
                        ),
                        trailing: GestureDetector(
                          onTap: () {
                            setState(() {
                              friend['selected'] = !friend['selected'];
                            });
                            // Nếu chọn thì gửi lời mời kết bạn
                            if (friend['selected']) {
                              addFriend(friend['_id']);
                            }
                          },
                          child: Icon(
                            friend['selected']
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            size: 22,
                            color: friend['selected']
                                ? const Color(0xFF00CEA6)
                                : Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}