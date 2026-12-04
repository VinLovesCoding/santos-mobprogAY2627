import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/detail_screen.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = [
    {
      'name': 'Tony Stark',
      'post': 'Mark LXXXV Armor Test',
      'description': 'Liked your comment on Avengers Tower update.',
      'profileImagePath': 'assets/icons/images/tony_stark_profile.png',
    },
    {
      'name': 'Steve Rogers',
      'post': 'Morning Run in Brooklyn',
      'description': 'Mentioned you in a post: "On your left!"',
      'profileImagePath': 'assets/icons/images/steve_profile.png',
    },
    {
      'name': 'Natasha Romanoff',
      'post': 'Budapest Mission Archive',
      'description': 'Reacted to your photo.',
      'profileImagePath': 'assets/icons/images/natasha_romanoff_profile.png',
    },
    {
      'name': 'Bruce Banner',
      'post': 'Gamma Lab Research Notes',
      'description': 'Commented: "The calculations look solid."',
      'profileImagePath': 'assets/icons/images/bruce_banner_profile.png',
    },
    {
      'name': 'Thor Odinson',
      'post': 'New Asgard Sunset',
      'description': 'Shared your post to their timeline.',
      'profileImagePath': 'assets/icons/images/thor_odinson_profile.png',
    },
    {
      'name': 'Peter Parker',
      'post': 'Queens Rooftop Patrol',
      'description': 'Tagged you in a photo from Midtown.',
      'profileImagePath': 'assets/icons/images/peter_parker_profile.png',
    },
    {
      'name': 'Wanda Maximoff',
      'post': 'Weekend Coffee in Westview',
      'description': 'Liked your status update.',
      'profileImagePath': 'assets/icons/images/wanda_maximoff_profile.png',
    },
    {
      'name': 'Clint Barton',
      'post': 'Archery Range Practice',
      'description': 'Replied to your comment on their post.',
      'profileImagePath': 'assets/icons/images/clint_barton_profile.png',
    },
    {
      'name': 'Stephen Strange',
      'post': 'Sanctum Sanctorum Library',
      'description': 'Invited you to an upcoming event.',
    },
    {
      'name': 'T\'Challa',
      'post': 'Wakanda Tech Expo 2026',
      'description': 'Posted a new update you might be interested in.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationItem(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImagePath: item['profileImagePath'],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => DetailScreen(
                    userName: item['name']!,
                    postContent: '${item['post']}\n\n${item['description']}',
                    date: '',
                    numOfLikes: 0,
                    imageUrl: '',
                    profileImageUrl: item['profileImagePath'] ?? '',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
