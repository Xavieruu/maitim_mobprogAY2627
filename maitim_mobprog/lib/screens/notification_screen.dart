import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications (name, post, description, optional imageUrl).
  // imageUrl can be an asset path or a network URL.
  // Leave it out (or empty) and the default icon is shown.
  final List<Map<String, String>> _notifications = [
    {'name': 'Taylor Swift', 'post': 'My pet happy dog!', 'description': 'Liked your post', 'imageUrl': 'assets/icons/taylor.png'},
    {'name': 'Karl Andrew De Leon', 'post': 'Lab Activity 2', 'description': 'Tagged you in a post', 'imageUrl': 'assets/icons/karl.png'},
    {'name': 'Bruno Mars', 'post': 'New profile picture', 'description': 'Commented on your post', 'imageUrl': 'assets/icons/bruno.png'},
    {'name': 'Lebron James', 'post': 'Weekend plans', 'description': 'Shared your post to their feed', 'imageUrl': 'assets/icons/lebron.png'},
    {'name': 'Billie Eilish', 'post': 'My pet happy dog!', 'description': 'Reacted to your post'},
    {'name': 'Sophia Abegail Dagoc', 'post': 'Study session', 'description': 'Liked your comment', 'imageUrl': 'assets/icons/soph.png'},
    {'name': 'Ed Sheeran', 'post': 'Throwback photo', 'description': 'Replied to your comment'},
    {'name': 'Jose Protacio Rizal', 'post': 'Wazzup facebook!', 'description': 'Shared your post', 'imageUrl': 'assets/icons/rizal.png'},
    {'name': 'Ariana Grande', 'post': 'My pet happy dog!', 'description': 'Liked your post and commented'},
    {'name': 'Stephen Curry', 'post': 'Good morning everyone!', 'description': 'Mentioned you in a comment', 'imageUrl': 'assets/icons/wardell.png'},
    // Network image example
    {'name': 'Manny Pacquiao', 'post': 'Weekend plans', 'description': 'Commented on your post', 'imageUrl': 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'},
    {'name': 'Jerrymie Liwag', 'post': 'Lab Activity 2', 'description': 'Replied to your comment', 'imageUrl': 'assets/icons/jm.png'},
    {'name': 'Olivia Rodrigo', 'post': 'New profile picture', 'description': 'Liked your post'},
    {'name': 'Cristiano Ronaldo', 'post': 'My pet happy dog!', 'description': 'Reacted to your post'},
    {'name': 'The Weeknd', 'post': 'Throwback photo', 'description': 'Tagged you in a photo'},
    {'name': 'Jade Ashley Bino', 'post': 'Study session', 'description': 'Liked your post', 'imageUrl': 'assets/icons/jade.png'},
    {'name': 'Sarah Geronimo', 'post': 'Lab Activity 2', 'description': 'Liked your comment'},
    {'name': 'Dwayne Johnson', 'post': 'Good morning everyone!', 'description': 'Shared your post'},
    {'name': 'Adele', 'post': 'Weekend plans', 'description': 'Commented on your post'},
    {'name': 'Keanu Reeves', 'post': 'My pet happy dog!', 'description': 'Replied to your comment'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item['name'] ?? '',
            post: 'Posted: ${item['post'] ?? ''}',
            description: item['description'] ?? '',
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}