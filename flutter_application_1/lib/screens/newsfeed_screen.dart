import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Carl "CJ" Johnson',
          postContent: 'Ah shit, here we go again. #GroveStreet #SanAndreas',
          date: 'Just now',
          numOfLikes: 3000,
          hasImage: true,
          imagePath: 'assets/icons/images/cj_meme.jpg',
          profileImagePath: 'assets/icons/images/cj_profile.png',
        ),
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          hasImage: false,
          profileImagePath: 'assets/icons/images/steve_profile.png',
        ),
        NewsfeedCard(
          userName: 'Big Smoke',
          postContent: 'All we had to do was follow the damn train, CJ!',
          date: '4 hours ago',
          numOfLikes: 850,
          hasImage: false,
          profileImagePath: 'assets/icons/images/big_smoke_profile.png',
        ),
        NewsfeedCard(
          userName: 'Sweet Johnson',
          postContent: 'Grove Street for life.',
          date: '6 hours ago',
          numOfLikes: 420,
          hasImage: false,
        ),
        NewsfeedCard(
          userName: 'Peter Parker',
          postContent: 'Swinging through the city before class!',
          date: 'Yesterday at 4:30 PM',
          numOfLikes: 512,
          hasImage: false,
          profileImagePath: 'assets/icons/images/peter_parker_profile.png',
        ),
        NewsfeedCard(
          userName: 'Natasha Romanoff',
          postContent: 'Training session complete. Ready for the next mission.',
          date: 'Yesterday at 7:00 PM',
          numOfLikes: 245,
          hasImage: false,
          profileImagePath: 'assets/icons/images/natasha_romanoff_profile.png',
        ),
        NewsfeedCard(
          userName: 'Bruce Banner',
          postContent: 'Lab tests looking stable today.',
          date: '2 days ago',
          numOfLikes: 128,
          hasImage: false,
          profileImagePath: 'assets/icons/images/bruce_banner_profile.png',
        ),
        NewsfeedCard(
          userName: 'Sam Wilson',
          postContent: 'On your left!',
          date: '3 days ago',
          numOfLikes: 410,
          hasImage: false,
        ),
        NewsfeedCard(
          userName: 'Thor Odinson',
          postContent: 'Another feast worthy of Asgard!',
          date: '4 days ago',
          numOfLikes: 920,
          hasImage: false,
          profileImagePath: 'assets/icons/images/thor_odinson_profile.png',
        ),
        NewsfeedCard(
          userName: 'Carol Danvers',
          postContent: 'Checking in from orbit.',
          date: '5 days ago',
          numOfLikes: 1540,
          hasImage: false,
        ),
      ],
    );
  }
}
