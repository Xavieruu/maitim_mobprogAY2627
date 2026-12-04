import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Jose Protacio Rizal',
      'postContent': 'Wazzup facebook!',
      'numOfLikes': 10094,
      'date': 'October 11, 1969',
      'profileImageUrl': 'assets/icons/rizal.png',
    },
    {
      'userName': 'Ashton Xavier Maitim',
      'postContent': 'My pet happy dog!',
      'numOfLikes': 149,
      'imageUrl': 'assets/images/dog.jpg',
      'profileImageUrl': 'assets/icons/cute.png',
      'date': 'November 19, 2026',
    },
    {
      'userName': 'Bruno Mars',
      'postContent': 'New playlist soon?',
      'numOfLikes': 61300,
      'date': 'November 22, 2026',
      'profileImageUrl': 'assets/icons/bruno.png',
    },
    {
      'userName': 'Jade Ashley Bino',
      'postContent': 'Finally finished our lab activity!',
      'numOfLikes': 87,
      'date': 'November 22, 2026',
      'profileImageUrl': 'assets/icons/jade.png',
    },
    {
      'userName': 'Taylor Swift',
      'postContent': 'Happy weekend, everyone!',
      'numOfLikes': 78200,
      'date': 'November 21, 2026',
      'profileImageUrl': 'assets/icons/taylor.png',
      'imageUrl': 'assets/images/taylor.png',
    },
    {
      'userName': 'Stephen Curry',
      'postContent': 'Gold medal for the win!',
      'numOfLikes': 41200,
      'imageUrl': 'assets/images/curry.png',
      'profileImageUrl': 'assets/icons/wardell.png',
      'date': 'November 20, 2026',
    },
    {
      'userName': 'Karl Andrew De Leon',
      'postContent': 'Quiz tomorrow. Send help.',
      'numOfLikes': 12,
      'date': 'November 18, 2026',
      'profileImageUrl': 'assets/icons/karl.png',
    },
    {
      'userName': 'Lebron James',
      'postContent': 'LEBROOOOOOOOOOOOOOONNNNN',
      'numOfLikes': 52300,
      'date': 'November 17, 2026',
      'profileImageUrl': 'assets/icons/lebron.png',
    },
    {
      'userName': 'Sophia Abegail Dagoc',
      'postContent': 'Ganda lang!',
      'numOfLikes': 230,
      'date': 'November 15, 2026',
      'profileImageUrl': 'assets/icons/soph.png',
      'imageUrl': 'assets/images/sophia.png',
    },
    {
      // Network post image example
      'userName': 'Jerrymie Liwag',
      'postContent': 'Chillin like a villain',
      'numOfLikes': 56,
      'date': 'November 14, 2026',
      'profileImageUrl': 'assets/icons/jm.png',
      'imageUrl': 'https://picsum.photos/id/1074/600/400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          userName: post['userName'] ?? '',
          postContent: post['postContent'] ?? '',
          numOfLikes: post['numOfLikes'] ?? 0,
          date: post['date'] ?? '',
          imageUrl: post['imageUrl'] ?? '',
          profileImageUrl: post['profileImageUrl'] ?? '',
        );
      },
    );
  }
}