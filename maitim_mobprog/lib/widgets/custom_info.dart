import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

// Used by the notifications (opens the detail screen when tapped)
// and by the About tab (atProfile: true, not clickable).
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.imageUrl = '',
    this.numOfLikes = 0,
  });

  final String name;
  // Post Title
  final String post;
  // Post Content
  final String description;
  final Widget icon; // shown when there is no profile image
  final String profileImageUrl; // asset path or network URL, empty = icon
  final String date;
  final int numOfLikes;
  final String imageUrl; // post image for the detail screen, empty = none
  final bool atProfile; // true = does not open the detail screen

  // Enhancement 2: the icon is now an image (circle), or the icon if there
  // is no image. On the profile (About tab) it stays a rounded square so
  // logos are not cut into a circle.
  Widget _buildLeading() {
    final double size = ScreenUtil().setSp(50);
    final Widget fallback = Center(child: icon);
    final provider = imageProviderFor(profileImageUrl);

    Widget child;
    if (provider == null) {
      child = fallback;
    } else {
      final Widget image = Image(
        image: provider,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
      child = atProfile
          ? ClipRRect(
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
              child: image,
            )
          : ClipOval(child: image);
    }

    return SizedBox(width: size, height: size, child: child);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Enhancement 1 (same as PostCard): tap opens the detail screen.
      onTap: atProfile
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: name,
                    postContent: description,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl,
                    profileImageUrl: profileImageUrl,
                  ),
                ),
              );
            },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            _buildLeading(),
            SizedBox(
              width: ScreenUtil().setWidth(10),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: atProfile ? post : 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(
                      height: ScreenUtil().setHeight(5),
                    ),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}