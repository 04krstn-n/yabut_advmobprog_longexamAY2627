import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/post.dart'; 
import '../models/user.dart';
import '../services/post_service.dart'; 
import '../services/user_service.dart'; 
import '../services/auth_service.dart';
import '../screens/detail_screen.dart'; 
import '../widgets/custom_font.dart'; 
import '../widgets/custom_loader.dart'; 
import '../widgets/post_card.dart';

// made newsfeed Stateful so it can fetch real posts and comments from dummyjson for enhancement 2 and 3
class NewsFeedScreen extends StatefulWidget {
  final User? currentUser;
  const NewsFeedScreen({super.key, this.currentUser});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _FeedData {
  final List<Post> posts;
  final Map<int, User> usersById;
  _FeedData({required this.posts, required this.usersById});
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final PostService _postService = PostService();
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  late Future<_FeedData> _feedFuture;

  User? _resolvedCurrentUser;

  @override
  void initState() {
    super.initState();
    _feedFuture = _loadFeed();
    _resolvedCurrentUser = widget.currentUser; // use it immediately if it's already there
    _loadCurrentUserDirectly();
  }

  Future<void> _loadCurrentUserDirectly() async {
    final User? user = await _authService.getSavedUser();
    if (!mounted || user == null) return;
    setState(() => _resolvedCurrentUser = user);
  }

  // added this function so that posts, users, and comments can be loaded from dummyjson for enhancement 2 and 3
  Future<_FeedData> _loadFeed() async {
    final results = await Future.wait([
      _postService.getPosts(limit: 20),
      _userService.getUsers(limit: 0),
    ]);

    final posts = results[0] as List<Post>;
    final users = results[1] as List<User>;
    final usersById = {for (final u in users) u.id: u};

    return _FeedData(posts: posts, usersById: usersById);
  }

  // added a feature when tapping a post in the newsfeed, it opens the real post
  // showing its real comments, same as tapping a post on profile screen for enhancement 3
  void _openPost(Post post, User? author) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          postId: post.id,
          currentUser: _resolvedCurrentUser,
          userName: author?.fullName ?? 'Unknown User',
          postContent: post.body,
          date: 'Just now',
          numOfLikes: post.likes,
          avatar: null,
          postImage: null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_FeedData>(
      future: _feedFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(60)),
            child: Center(child: CustomLoader(color: FB_DARK_PRIMARY)),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(20.sp),
              child: CustomFont(
                text: 'Could not load the newsfeed. Pull to refresh or try again later.',
                fontSize: 14.sp,
                color: Colors.grey,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final _FeedData data = snapshot.data!;
        final List<Post> posts = data.posts;

        if (posts.isEmpty) {
          return Center(
            child: CustomFont(text: 'No posts yet.', fontSize: 14.sp, color: Colors.grey),
          );
        }

        final adsItems = buildAdsItems(count: 6);
        final children = <Widget>[];
        int adsSectionsAdded = 0;

        for (int i = 0; i < posts.length; i++) {
          final Post post = posts[i];
          final User? author = data.usersById[post.userId];

          children.add(
            PostCard(
              userName: author?.fullName ?? 'Unknown User',
              postContent: post.body,
              numOfLikes: post.likes,
              date: 'Just now',
              profileImageUrl: author?.image,
              onTap: () => _openPost(post, author),
            ),
          );

          if (adsSectionsAdded < 4 && i < posts.length - 1) {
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
      },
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
          color: Theme.of(context).colorScheme.onSurface,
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

// ads content from the old mobprog activities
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

List<Widget> buildAdsItems({int count = 6}) {
  final items = <Widget>[];

  for (int i = 0; i < count; i++) {
    final ad = adsData[i % adsData.length];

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
