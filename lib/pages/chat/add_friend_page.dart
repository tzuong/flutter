import 'package:flutter/material.dart';

class AddFriendPage extends StatefulWidget {
  const AddFriendPage({super.key});

  @override
  State<AddFriendPage> createState() => _AddFriendPageState();
}

class _AddFriendPageState extends State<AddFriendPage> {
  final List<Map<String, dynamic>> friends = [
    {
      'name': 'Pena Valdez',
      'avatar': 'assets/images/avatars/pena.png',
      'selected': false,
    },
    {
      'name': 'Gil Hajoon',
      'avatar': 'assets/images/avatars/gil.png',
      'selected': true,
    },
    {
      'name': 'Fitzgerald',
      'avatar': 'assets/images/avatars/fit.png',
      'selected': false,
    },
    {
      'name': 'KerriBarber',
      'avatar': 'assets/images/avatars/kerri.png',
      'selected': true,
    },
    {
      'name': 'WhiteCastaneda',
      'avatar': 'assets/images/avatars/white.png',
      'selected': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final selectedFriends =
        friends.where((f) => f['selected'] == true).toList();

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 251, 251),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 251, 251, 251),
        elevation: 0,
        centerTitle: true,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Add Friends',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: selectedFriends.isEmpty
                ? null
                : () {
                    // 👉 TRẢ DANH SÁCH BẠN ĐÃ CHỌN
                    Navigator.pop(context, selectedFriends);
                  },
            child: Text(
              'DONE',
              style: TextStyle(
                color: selectedFriends.isEmpty
                    ? Colors.grey
                    : const Color(0xFF00CEA6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      // ================= BODY =================
      body: Column(
        children: [
          // ===== SEARCH =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search Friend',
                  prefixIcon: Icon(Icons.search, size: 18),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ===== SELECTED FRIENDS (AVATAR ROW) =====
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
                              friend['selected'] = false;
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

          // ===== FRIEND LIST =====
          Expanded(
            child: ListView.builder(
              itemCount: friends.length,
              itemBuilder: (context, index) {
                final friend = friends[index];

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
