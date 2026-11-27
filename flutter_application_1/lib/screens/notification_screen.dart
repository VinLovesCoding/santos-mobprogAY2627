import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = [
    {
      'name': 'Tony Stark',
      'post': 'Mark LXXXV Armor Test',
      'description': 'Liked your comment on Avengers Tower update.',
    },
    {
      'name': 'Steve Rogers',
      'post': 'Morning Run in Brooklyn',
      'description': 'Mentioned you in a post: "On your left!"',
    },
    {
      'name': 'Natasha Romanoff',
      'post': 'Budapest Mission Archive',
      'description': 'Reacted to your photo.',
    },
    {
      'name': 'Bruce Banner',
      'post': 'Gamma Lab Research Notes',
      'description': 'Commented: "The calculations look solid."',
    },
    {
      'name': 'Thor Odinson',
      'post': 'New Asgard Sunset',
      'description': 'Shared your post to their timeline.',
    },
    {
      'name': 'Peter Parker',
      'post': 'Queens Rooftop Patrol',
      'description': 'Tagged you in a photo from Midtown.',
    },
    {
      'name': 'Wanda Maximoff',
      'post': 'Weekend Coffee in Westview',
      'description': 'Liked your status update.',
    },
    {
      'name': 'Clint Barton',
      'post': 'Archery Range Practice',
      'description': 'Replied to your comment on their post.',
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
          );
        },
      ),
    );
  }
}
