import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/api_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic> userData = {};
  List<dynamic> photos = [];
  List<dynamic> journeys = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final data = await ApiService.get('/profile');

      setState(() {
        userData = data;
        photos = data['photos'] ?? [];
        journeys = data['journeys'] ?? [];
        isLoading = false;
      });
    } catch (e) {
      print('Lỗi tải profile: $e');

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> uploadAvatar() async {
    final picker = ImagePicker();

    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      try {
        final result = await ApiService.uploadFile(
          '/profile/upload-avatar',
          pickedFile.path,
          'avatar',
        );

        setState(() {
          userData['avatar'] = result['avatarUrl'];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã cập nhật avatar'),
          ),
        );
      } catch (e) {
        print('Lỗi upload avatar: $e');
      }
    }
  }

  Future<void> uploadBanner() async {
    final picker = ImagePicker();

    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      try {
        final result = await ApiService.uploadFile(
          '/profile/upload-banner',
          pickedFile.path,
          'banner',
        );

        setState(() {
          userData['banner'] = result['bannerUrl'];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã cập nhật banner'),
          ),
        );
      } catch (e) {
        print('Lỗi upload banner: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFFBFBFB),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //////////////////////////////////////
            // HEADER
            //////////////////////////////////////

            Stack(
              clipBehavior: Clip.none,
              children: [
                GestureDetector(
                  onTap: uploadBanner,
                  child: Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          userData['banner'] ??
                              'assets/images/profile/profile_banner.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const Positioned(
                  top: 40,
                  right: 20,
                  child: Icon(
                    Icons.settings_outlined,
                    color: Colors.white,
                    size: 22,
                  ),
                ),

                Positioned(
                  top: 150,
                  right: 20,
                  child: GestureDetector(
                    onTap: uploadBanner,
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),

                //////////////////////////////////////
                // INFO BOX
                //////////////////////////////////////

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -72,
                  child: Container(
                    padding:
                        const EdgeInsets.fromLTRB(128, 20, 16, 20),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          userData['name'] ?? 'Yoo Jin',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          userData['email'] ??
                              'yoojin@gmail.com',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                //////////////////////////////////////
                // AVATAR
                //////////////////////////////////////

                Positioned(
                  left: 16,
                  bottom: -40,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundColor:
                            const Color(0xFFFBFBFB),
                        child: CircleAvatar(
                          radius: 44,
                          backgroundImage: AssetImage(
                            userData['avatar'] ??
                                'assets/images/profile/avatar_yoojin.png',
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: -6,
                        left: 0,
                        right: 0,
                        child: Align(
                          alignment:
                              Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: uploadAvatar,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black
                                        .withOpacity(0.25),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                    offset:
                                        const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Color(0xFF00CEA6),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 120),

            //////////////////////////////////////
            // MY PHOTOS
            //////////////////////////////////////

            _sectionTitle('My Photos'),

            const SizedBox(height: 12),

            _buildPhotoGrid(),

            const SizedBox(height: 24),

            //////////////////////////////////////
            // MY JOURNEYS
            //////////////////////////////////////

            _sectionTitle('My Journeys'),

            const SizedBox(height: 12),

            _buildJourneys(),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////
  // PHOTO GRID
  //////////////////////////////////////

  Widget _buildPhotoGrid() {
    if (photos.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text('No photos yet'),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              for (int i = 0;
                  i < (photos.length > 3 ? 3 : photos.length);
                  i++)
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(right: 8),
                    child: _ImageItem(
                      photos[i].toString(),
                    ),
                  ),
                ),
            ],
          ),

          if (photos.length > 3)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _ImageItem(
                photos[3].toString(),
                height: 180,
              ),
            ),
        ],
      ),
    );
  }

  //////////////////////////////////////
  // JOURNEYS
  //////////////////////////////////////

  Widget _buildJourneys() {
    if (journeys.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text('No journeys yet'),
      );
    }

    return Column(
      children: journeys.map((journey) {
        return _JourneyGrid(
          title: journey['title'] ?? '',
          location: journey['location'] ?? '',
          date: journey['date'] ?? '',
          leftImage: journey['leftImage'] ?? '',
          rightTop: journey['rightTop'] ?? '',
          rightBottom: journey['rightBottom'] ?? '',
          likes: journey['likes'] ?? 0,
        );
      }).toList(),
    );
  }

  //////////////////////////////////////
  // SECTION TITLE
  //////////////////////////////////////

  static Widget _sectionTitle(String title) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// IMAGE ITEM
//////////////////////////////////////////////////

class _ImageItem extends StatelessWidget {
  final String image;
  final double height;

  const _ImageItem(
    this.image, {
    this.height = 110,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        image,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}

//////////////////////////////////////////////////
// JOURNEY GRID
//////////////////////////////////////////////////

class _JourneyGrid extends StatelessWidget {
  final String title;
  final String location;
  final String date;
  final String leftImage;
  final String rightTop;
  final String rightBottom;
  final int likes;

  const _JourneyGrid({
    required this.title,
    required this.location,
    required this.date,
    required this.leftImage,
    required this.rightTop,
    required this.rightBottom,
    this.likes = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(12),
                  child: Image.asset(
                    leftImage,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12),
                      child: Image.asset(
                        rightTop,
                        height: 106,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 8),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12),
                      child: Image.asset(
                        rightBottom,
                        height: 106,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              const Icon(
                Icons.location_on,
                size: 16,
                color: Color(0xFF00CEA6),
              ),

              const SizedBox(width: 4),

              Text(
                location,
                style: const TextStyle(
                  color: Color(0xFF00CEA6),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              Row(
                children: [
                  const Icon(
                    Icons.favorite,
                    size: 16,
                    color: Colors.red,
                  ),

                  const SizedBox(width: 4),

                  Text('$likes'),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}