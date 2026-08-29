import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/post.dart';
import '../models/user.dart'; 
import '../services/post_service.dart'; 
import '../widgets/custom_font.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_loader.dart'; 
import '../widgets/post_card.dart';
import '../screens/detail_screen.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  // made profile screen inherit or load the logged-in user to load the user's own posts from dummyjson for enhancement 2
  final User? currentUser;
  const ProfileScreen({super.key, this.currentUser});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _authService = AuthService();
  User? _resolvedCurrentUser;

  @override
  void initState() {
    super.initState();
    _resolvedCurrentUser = widget.currentUser;
    _loadCurrentUserDirectly(); 
  }

  Future<void> _loadCurrentUserDirectly() async {
    final User? user = await _authService.getSavedUser();
    if (!mounted || user == null) return;
    setState(() => _resolvedCurrentUser = user);
  }

  @override
  Widget build(BuildContext context) {
    final String displayName = _resolvedCurrentUser?.fullName ?? "Guest User";
    final String avatarUrl = _resolvedCurrentUser?.image ??
        "https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR";

    return Scaffold( 
      body: DefaultTabController(
        length: 3,
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        image: const DecorationImage(
                          image: NetworkImage("https://drive.google.com/uc?export=view&id=1RtIhi8sZoYdC2AfsLroNWWvUbezLksNX"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -50,
                      left: ScreenUtil().setWidth(20),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(avatarUrl),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey[300],
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.black,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(55)),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: displayName, 
                        fontSize: ScreenUtil().setSp(20),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(height: ScreenUtil().setHeight(5)),
                      Row(
                        children: [
                          CustomFont(
                            text: '465',
                            fontSize: ScreenUtil().setSp(15),
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomFont(
                            text: 'followers',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.grey,
                            fontWeight: FontWeight.w200,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          Icon(
                            Icons.circle,
                            size: ScreenUtil().setSp(5),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          CustomFont(
                            text: '341',
                            fontSize: ScreenUtil().setSp(15),
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomFont(
                            text: 'following',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.grey,
                            fontWeight: FontWeight.w200,
                          ),
                        ],
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      Row(
                        children: [
                          CustomButton(
                            buttonName: 'Follow',
                            onPressed: () {},
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomButton(
                            buttonName: 'Message',
                            onPressed: () {},
                            buttonType: 'outlined',
                            fontColor: Theme.of(context).colorScheme.onSurface,
                            outlineColor: Theme.of(context).colorScheme.onSurface,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                TabBar(
                  indicatorColor: FB_DARK_PRIMARY,
                  tabs: [
                    Tab(
                      child: CustomFont(
                        text: 'Posts',
                        fontSize: ScreenUtil().setSp(15),
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'About',
                        fontSize: ScreenUtil().setSp(15),
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'Photos',
                        fontSize: ScreenUtil().setSp(15),
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: ScreenUtil().setHeight(2000),
                  child: TabBarView(
                    children: [
                      ProfilePostsTab(currentUser: _resolvedCurrentUser),
                      aboutMeTab(context),
                      photosTab(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// changed to a StatefulWidget that fetches the logged-in user's posts from dummyjson for enhancement 2
class ProfilePostsTab extends StatefulWidget {
  final User? currentUser;
  const ProfilePostsTab({super.key, required this.currentUser});

  @override
  State<ProfilePostsTab> createState() => _ProfilePostsTabState();
}

class _ProfilePostsTabState extends State<ProfilePostsTab> {
  final PostService _postService = PostService();
  final AuthService _authService = AuthService();
  late Future<List<Post>> _postsFuture; 
  User? _resolvedCurrentUser;

  @override
  void initState() {
    super.initState();
    _resolvedCurrentUser = widget.currentUser;
    _postsFuture = _loadPosts();
    if (_resolvedCurrentUser == null) {
      _loadCurrentUserDirectly();
    }
  }

  Future<void> _loadCurrentUserDirectly() async {
    final User? user = await _authService.getSavedUser();
    if (!mounted || user == null) return;
    setState(() {
      _resolvedCurrentUser = user;
      _postsFuture = _loadPosts();
    });
  }

  // added a feature to render post on the profile_screen by userID from dummyjson for enhancement 2
  Future<List<Post>> _loadPosts() {
    final int? userId = _resolvedCurrentUser?.id; 
    if (userId == null) return Future.value(<Post>[]);
    return _postService.getPostsByUserId(userId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Post>>(
      future: _postsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(60)),
            child: Center(
              child: CustomLoader(color: FB_DARK_PRIMARY),
            ),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: EdgeInsets.all(ScreenUtil().setWidth(20)),
            child: CustomFont(
              text: 'Could not load posts. Pull down to refresh or try again later.',
              fontSize: ScreenUtil().setSp(14),
              color: Colors.grey,
            ),
          );
        }

        final List<Post> posts = snapshot.data ?? [];
        if (posts.isEmpty) {
          return Padding(
            padding: EdgeInsets.all(ScreenUtil().setWidth(20)),
            child: CustomFont(
              text: 'No posts yet.',
              fontSize: ScreenUtil().setSp(14),
              color: Colors.grey,
            ),
          );
        }

        final String userName = _resolvedCurrentUser?.fullName ?? 'Guest User';
        final String avatarUrl = _resolvedCurrentUser?.image ?? '';

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final Post post = posts[index];
            void openPost() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // made the detail screen receive the real postId through so it can load this post's comments for enhancement 3
                  builder: (context) => DetailScreen(
                    postId: post.id,
                    currentUser: _resolvedCurrentUser,
                    userName: userName,
                    postContent: post.body,
                    date: 'Just now',
                    numOfLikes: post.likes,
                    avatar: null,
                    postImage: null,
                  ),
                ),
              );
            }

            return PostCard(
              userName: userName,
              profileImageUrl: avatarUrl,
              postContent: post.body,
              date: 'Just now',
              numOfLikes: post.likes,
              onTap: openPost,
            );
          },
        );
      },
    );
  }
}

Widget aboutMeTab(BuildContext context) {
  final Color textColor = Theme.of(context).colorScheme.onSurface;
  final Color cardColor = Theme.of(context).cardColor;

  return SingleChildScrollView(
    padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomFont(
          text: 'Details',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
        SizedBox(height: ScreenUtil().setHeight(10)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.work_outline, size: 18, color: Colors.grey),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(14),
                        color: textColor,
                      ),
                      children: const [
                        TextSpan(text: 'Studies at '),
                        TextSpan(
                          text: 'National University - Manila Philippines',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  const Icon(Icons.school_outlined, size: 18, color: Colors.grey),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(14),
                        color: textColor,
                      ),
                      children: const [
                        TextSpan(text: 'Studied at '),
                        TextSpan(
                          text: 'Camiling Catholic School, Inc.',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 18, color: Colors.grey),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(14),
                        color: textColor,
                      ),
                      children: const [
                        TextSpan(text: 'Lives in '),
                        TextSpan(
                          text: 'Cainta, Rizal',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  const Icon(Icons.more_horiz, size: 18, color: Colors.grey),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomFont(
                    text: 'See your About info',
                    fontSize: ScreenUtil().setSp(14),
                    color: textColor,
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    ),
  );
}

Widget photosTab(BuildContext context) {
   return GridView.count(
    primary: false,
    padding: const EdgeInsets.all(20),
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    crossAxisCount: 2,
    children: <Widget>[
      GestureDetector(
        child: Image.network(
          'https://drive.google.com/uc?export=view&id=1RtIhi8sZoYdC2AfsLroNWWvUbezLksNX',
          scale: 10,
        ),
        onTap: () => customShowImageDialog(
          context,
          imageUrl:
              'https://drive.google.com/uc?export=view&id=1RtIhi8sZoYdC2AfsLroNWWvUbezLksNX',
        ),
      ),
      GestureDetector(
        onTap: () => customShowImageDialog(
          context,
          provider: const AssetImage("assets/images/willow2.png"),
        ),
        child: Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.asset(
            "assets/images/willow2.png",
          ),
        ),
      ),
      GestureDetector(
        onTap: () => customShowImageDialog(
          context,
          provider: const AssetImage("assets/images/willow3.png"),
        ),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: DecorationImage(
              image: AssetImage("assets/images/willow3.png"),
            ),
          ),
        ),
      ),
    ],
  );
}
