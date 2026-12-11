import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Enhancement 1 and 2: profile details in one place, easy to change.
  // Image values can be an asset path or a network URL.
  static const String _fullName = PROFILE_NAME;
  static const String _bio = 'BSIT student at National University Manila';
  static const String _coverUrl = 'https://picsum.photos/id/1018/800/400';
  static const String _avatarUrl = 'assets/icons/cute.png';
  static const String _followers = '1.2K';
  static const String _following = '305';

  // Enhancement 5: photos for the GridView.
  static const List<String> _photoList = [
    'assets/images/ash10(1).png',
    'assets/images/dog.jpg',
    'assets/images/ash10(2).png',
    'assets/images/cat.png',
    'assets/images/ash10(3).png',
    'assets/images/bunny.png',
    'assets/images/ash10(4).png',
    'assets/images/hedgehog.png',
  ];

  // Cover photo: grey background if the value is empty or fails to load.
  DecorationImage? _coverImage() {
    final provider = imageProviderFor(_coverUrl);
    if (provider == null) return null;
    return DecorationImage(
      image: provider,
      fit: BoxFit.cover,
      onError: (error, stackTrace) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = imageProviderFor(_avatarUrl);

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: _coverImage(),
                    ),
                  ),
                  Positioned(
                    bottom: -54,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // White ring so the photo stands out from the cover.
                        CircleAvatar(
                          radius: 54,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey[300],
                            backgroundImage: avatarProvider,
                            onBackgroundImageError:
                                avatarProvider == null ? null : (e, s) {},
                            child: avatarProvider == null
                                ? const Icon(Icons.person,
                                    size: 50, color: Colors.black54)
                                : null,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 17,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey[200],
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(62)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _fullName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(22),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    CustomText(
                      text: _bio,
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.grey,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(8)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(12)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                          backgroundColor: FB_PRIMARY,
                          fontColor: Colors.white,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                          fontColor: FB_DARK_PRIMARY,
                          outlineColor: FB_DARK_PRIMARY,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                indicatorWeight: 3,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: wall posts reuse PostCard (formerly newsfeed_card).
  // Light grey background so the cards stand out.
  Widget _posts() {
    return Container(
      color: Colors.grey[100],
      child: const Column(
        children: [
          PostCard(
            userName: _fullName,
            postContent: 'Kamusta!',
            numOfLikes: 100,
            date: 'December 4, 2026',
            profileImageUrl: _avatarUrl,
          ),
          PostCard(
            userName: _fullName,
            postContent: 'Kain ano tara?',
            numOfLikes: 100,
            date: 'December 3, 2026',
            imageUrl: 'https://picsum.photos/id/237/600/400',
            profileImageUrl: _avatarUrl,
          ),
          PostCard(
            userName: _fullName,
            postContent: 'I love my dog so much!',
            numOfLikes: 100,
            date: 'December 2, 2026',
            imageUrl: 'assets/images/dog.jpg',
            profileImageUrl: _avatarUrl,
          ),
        ],
      ),
    );
  }

  // Enhancement 4: About tab reuses CustomInformation (formerly notification).
  // atProfile: true means tapping an item does not open the detail screen.
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'National University Manila',
          description: 'Bachelor of Science in Information Technology',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
          profileImageUrl: 'assets/images/national-u.png',
          atProfile: true,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Skills',
          post: 'Flutter, React, Node.js',
          description: 'Web and mobile development',
          icon: Icon(Icons.code, size: ScreenUtil().setSp(35)),
          profileImageUrl: 'assets/images/techstack.png',
          atProfile: true,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Interests',
          post: 'Sleeping, Gaming, Coding',
          description: 'Esports',
          icon: Icon(Icons.sports_esports, size: ScreenUtil().setSp(35)),
          profileImageUrl: 'assets/images/interest.png',
          atProfile: true,
        ),
        const Divider(height: 1),
        const CustomInformation(
          name: 'Pets',
          post: 'A very happy dog',
          description: 'See the Photos tab',
          profileImageUrl: 'assets/images/dog.jpg',
          atProfile: true,
        ),
      ],
    );
  }

  // One grid cell: image if it loads, grey box with an icon if not.
  Widget _photoTile(String path) {
    final provider = imageProviderFor(path);
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        color: Colors.grey[300],
        child: provider == null
            ? const Icon(Icons.image_not_supported, color: Colors.grey)
            : Image(
                image: provider,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, color: Colors.grey),
              ),
      ),
    );
  }

  // Enhancement 5: Photos tab using GridView.
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: _photoList.map(_photoTile).toList(),
    );
  }
}