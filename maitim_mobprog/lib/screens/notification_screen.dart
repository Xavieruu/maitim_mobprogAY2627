import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications.
  //   name, post (title), description (shown as the post content on the
  //   detail screen), date, numOfLikes
  //   profileImageUrl: the round picture (asset path or network URL)
  //   imageUrl: the post picture on the detail screen
  // Leave an image out (or empty) and the fallback is used.
  final List<Map<String, dynamic>> _notifications = [
    {'name': 'Taylor Swift', 'post': 'My pet happy dog!', 'description': 'Liked your post', 'date': 'December 10, 2026', 'numOfLikes': 2000, 'profileImageUrl': 'assets/icons/taylor.png', 'imageUrl': 'assets/images/dog.jpg'},
    {'name': 'Karl Andrew De Leon', 'post': 'Lab Activity 2', 'description': 'Tagged you in a post', 'date': 'December 10, 2026', 'numOfLikes': 12, 'profileImageUrl': 'assets/icons/karl.png'},
    {'name': 'Bruno Mars', 'post': 'New profile picture', 'description': 'Commented on your post', 'date': 'December 9, 2026', 'numOfLikes': 340, 'profileImageUrl': 'assets/icons/bruno.png'},
    {'name': 'Lebron James', 'post': 'Weekend plans', 'description': 'Shared your post to their feed', 'date': 'December 9, 2026', 'numOfLikes': 5200, 'profileImageUrl': 'assets/icons/lebron.png'},
    {'name': 'Billie Eilish', 'post': 'My pet happy dog!', 'description': 'Reacted to your post', 'date': 'December 8, 2026', 'numOfLikes': 870, 'profileImageUrl': 'assets/icons/billie.png'},
    {'name': 'Sophia Abegail Dagoc', 'post': 'Study session', 'description': 'Liked your comment', 'date': 'December 8, 2026', 'numOfLikes': 230, 'profileImageUrl': 'assets/icons/soph.png', 'imageUrl': 'assets/images/sophia.png'},
    {'name': 'Ed Sheeran', 'post': 'Throwback photo', 'description': 'Replied to your comment', 'date': 'December 7, 2026', 'numOfLikes': 65, 'profileImageUrl': 'assets/icons/ed.png'},
    {'name': 'Jose Protacio Rizal', 'post': 'Wazzup facebook!', 'description': 'Shared your post', 'date': 'December 7, 2026', 'numOfLikes': 10094, 'profileImageUrl': 'assets/icons/rizal.png'},
    {'name': 'Ariana Grande', 'post':'My pet happy dog!', 'description': "Liked your post and commented", 'date': "December 6, 2026", 'numOfLikes': 1500, 'profileImageUrl': "assets/icons/ariana.png", 'imageUrl': "assets/images/dog.jpg"},
    {'name': "Stephen Curry", "post": "Good morning everyone!", "description": "Mentioned you in a comment", "date": "December 6, 2026", "numOfLikes": 410, "profileImageUrl": "assets/icons/wardell.png", "imageUrl": "assets/images/curry.png"},
    // Network image example (profile picture loaded from the web)
    {'name': 'Manny Pacquiao', 'post': 'Weekend plans', 'description': 'Commented on your post', 'date': 'December 5, 2026', 'numOfLikes': 98, 'profileImageUrl': 'assets/icons/manny.png'},
    {'name': 'Jerrymie Liwag', 'post': 'Lab Activity 2', 'description': 'Replied to your comment', 'date': 'December 5, 2026', 'numOfLikes': 56, 'profileImageUrl': 'assets/icons/jm.png'},
    {'name': 'Olivia Rodrigo', 'post': 'New profile picture', 'description': 'Liked your post', 'date': 'December 4, 2026', 'numOfLikes': 310, 'profileImageUrl': 'assets/icons/olivia.png'},
    {'name': 'Cristiano Ronaldo', 'post': 'My pet happy dog!', 'description': 'Reacted to your post', 'date': 'December 4, 2026', 'numOfLikes': 7300, 'profileImageUrl': 'assets/icons/ronaldo.png'},
    {'name': 'The Weeknd', 'post': 'Throwback photo', 'description': 'Tagged you in a photo', 'date': 'December 3, 2026', 'numOfLikes': 220, 'profileImageUrl': 'assets/icons/weeknd.png'},
    {'name': 'Jade Ashley Bino', 'post': 'Study session', 'description': 'Liked your post', 'date': 'December 3, 2026', 'numOfLikes': 87, 'profileImageUrl': 'assets/icons/jade.png'},
    {'name': 'Sarah Geronimo', 'post': 'Lab Activity 2', 'description': 'Liked your comment', 'date': 'December 2, 2026', 'numOfLikes': 640, 'profileImageUrl': 'assets/icons/sarah.png'},
    {'name': 'Dwayne Johnson', 'post': 'Good morning everyone!', 'description': 'Shared your post', 'date': 'December 2, 2026', 'numOfLikes': 4100, 'profileImageUrl': 'assets/icons/dwayne.png'},
    {'name': 'Adele', 'post': 'Weekend plans', 'description': 'Commented on your post', 'date': 'December 1, 2026', 'numOfLikes': 530, 'profileImageUrl': 'assets/icons/adele.png'},
    {'name': 'Keanu Reeves', 'post': 'My pet happy dog!', 'description': 'Replied to your comment', 'date': 'December 1, 2026', 'numOfLikes': 1900, 'profileImageUrl': 'assets/icons/keanu.png', 'imageUrl': 'assets/images/dog.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    // Material (not a coloured Container) so the tap ripple of each item
    // shows on top of the white background.
    return Material(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item['name'] ?? '',
            post: item['post'] ?? '',
            description: item['description'] ?? '',
            date: item['date'] ?? '',
            numOfLikes: item['numOfLikes'] ?? 0,
            profileImageUrl: item['profileImageUrl'] ?? '',
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}