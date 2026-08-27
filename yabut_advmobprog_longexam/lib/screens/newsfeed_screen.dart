import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = <PostCard>[
      PostCard(
        userName: 'Kierstein Yabut',
        postContent: 'Kamusta',
        numOfLikes: 2000,
        date: 'October 11',
        imageUrl:
            'https://drive.google.com/uc?export=view&id=1ofP7ZzNvkprL56alr2hmvobkT2GFKivq',
        profileImageUrl:
            'https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR',
      ),
      PostCard(
        userName: 'Sahlee Co',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        date: 'December 2',
        avatar: const AssetImage('assets/images/avatar2.jpg'),
      ),
      PostCard(
        userName: 'Cyrus Robles',
        postContent: 'Hello CCIT!',
        numOfLikes: 120,
        date: 'January 3',
        profileImageUrl:
            'https://image.petmd.com/files/inline-images/shiba-inu-black-and-tan-colors.jpg?VersionId=pLq84BE0jdMjXeDCUJ3JLFPuIWsVMUU',
      ),
      PostCard(
        userName: 'AJ Pontanilla',
        postContent: 'Study grind 💪',
        numOfLikes: 89,
        date: 'January 10',
        avatar: const AssetImage('assets/images/avatar2.jpg'),
      ),
    ];

    final adsItems = buildAdsItems(count: 6);

    final children = <Widget>[];
    int adsSectionsAdded = 0;

    for (int i = 0; i < posts.length; i++) {
      children.add(posts[i]);

      if (adsSectionsAdded < 4) {
        children.add(SizedBox(height: 6.h));
        children.add(const _AdsTitle());
        children.add(_AdsCarousel(items: adsItems));
        children.add(SizedBox(height: 4.h));
        adsSectionsAdded++;
      }
    }

    return ListView(
      padding: EdgeInsets.only(bottom: 20.h),
      children: children,
    );
  }
}

class _AdsTitle extends StatelessWidget {
  const _AdsTitle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Text(
        'Advertisement/Promotion',
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
    );
  }
}

class _AdsCarousel extends StatelessWidget {
  final List<Widget> items;
  const _AdsCarousel({required this.items});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 327.h,
        viewportFraction: 0.85,
        enableInfiniteScroll: false,
        padEnds: false,
      ),
      items: items,
    );
  }
}

final List<Map<String, String>> adsData = [
  {
    'userName': 'Kierstein Yabut',
    'postContent': 'Ikaw na ito!',
    'date': 'October 11',
    'imageUrl':
        'https://drive.google.com/uc?export=view&id=1RtIhi8sZoYdC2AfsLroNWWvUbezLksNX',
    'profileImageUrl':
        'https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR',
  },
  {
    'userName': 'Andrew Tan',
    'postContent': 'Limited offer! 🔥',
    'date': 'October 12',
    'imageUrl':
        'https://www.petplace.com/article/breed/media_15ad72c2fdb39acf09aafa9934912c89bfa08665a.jpeg?width=1200&format=pjpg&optimize=medium',
    'profileImageUrl':
        'https://image.petmd.com/files/inline-images/shiba-inu-black-and-tan-colors.jpg?VersionId=pLq84BE0jdMjXeDCUJ3JLFPuIWsVMUU',
  },
  {
    'userName': 'Anne Marie',
    'postContent': 'New arrivals today ✨',
    'date': 'October 13',
    'imageUrl':
        'https://images.unsplash.com/photo-1517841905240-472988babdf9',
    'profileImageUrl':
        'https://randomuser.me/api/portraits/women/44.jpg',
  },
  {
    'userName': 'Tech Store PH',
    'postContent': 'Upgrade your gear ⚡',
    'date': 'October 14',
    'imageUrl':
        'https://images.unsplash.com/photo-1518770660439-4636190af475',
    'profileImageUrl':
        'https://randomuser.me/api/portraits/lego/1.jpg',
  },
  {
    'userName': 'Pet Lovers',
    'postContent': 'Best food for your pets 🐶',
    'date': 'October 15',
    'imageUrl':
        'https://images.unsplash.com/photo-1507149833265-60c372daea22',
    'profileImageUrl':
        'https://randomuser.me/api/portraits/women/65.jpg',
  },
];

// Build 5–7 ads items
List<Widget> buildAdsItems({int count = 6}) {
  final items = <Widget>[];

  for (int i = 0; i < count; i++) {
    final ad = adsData[i % adsData.length]; // loops if count > list length

    items.add(
      PostCard(
        userName: ad['userName']!,
        postContent: ad['postContent']!,
        date: ad['date']!,
        imageUrl: ad['imageUrl'],
        profileImageUrl: ad['profileImageUrl'],
        isAds: true,
        adsMarket: ad['postContent'],
      ),
    );
  }

  return items;
}

