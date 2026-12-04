import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// Formerly Notification. Used by the notifications and the About tab.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl; // asset path or network URL, empty = use the icon
  final Widget? icon; // shown when there is no image, default is a person

  // Left side: the image if there is one, otherwise the icon.
  Widget _buildLeading() {
    final double size = ScreenUtil().setSp(50);
    final Widget fallback = icon ?? Icon(Icons.person, size: size);
    final provider = imageProviderFor(imageUrl);

    return SizedBox(
      width: size,
      height: size,
      child: provider == null
          ? Center(child: fallback)
          : ClipRRect(
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
              child: Image(
                image: provider,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Center(child: fallback),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}