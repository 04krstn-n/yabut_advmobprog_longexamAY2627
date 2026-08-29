import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/comment.dart';
import '../models/user.dart'; 
import '../services/comment_service.dart'; 
import '../services/post_service.dart'; 
import '../services/user_service.dart'; 
import '../services/auth_service.dart'; 
import '../screens/detail_screen.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_loader.dart'; 

// replaced the hardcoded sample notifications list with real recent activity pulled from dummyjson
class NotificationScreen extends StatefulWidget {
  // added a feature where opening a notification's post user can still can add a comment as the logged-in user for enhancement 3
  final User? currentUser;
  const NotificationScreen({super.key, this.currentUser});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotifData {
  final List<Comment> comments;
  final Map<int, User> usersById;
  _NotifData({required this.comments, required this.usersById});
}

class _NotificationScreenState extends State<NotificationScreen> {
  final CommentService _commentService = CommentService();
  final UserService _userService = UserService();
  final PostService _postService = PostService();
  final AuthService _authService = AuthService();
  late Future<_NotifData> _notifFuture;
  bool _isOpeningPost = false;

  User? _resolvedCurrentUser;

  @override
  void initState() {
    super.initState();
    _notifFuture = _loadNotifications();
    _resolvedCurrentUser = widget.currentUser;
    _loadCurrentUserDirectly(); 
  }

  Future<void> _loadCurrentUserDirectly() async {
    final User? user = await _authService.getSavedUser();
    if (!mounted || user == null) return;
    setState(() => _resolvedCurrentUser = user);
  }

  Future<_NotifData> _loadNotifications() async {
    final results = await Future.wait([
      _commentService.getComments(limit: 20),
      _userService.getUsers(limit: 0),
    ]);

    final comments = results[0] as List<Comment>;
    final users = results[1] as List<User>;
    final usersById = {for (final u in users) u.id: u};

    return _NotifData(comments: comments, usersById: usersById);
  }

  Future<void> _openComment(Comment comment) async {
    if (_isOpeningPost) return;
    setState(() => _isOpeningPost = true);

    try {
      final post = await _postService.getPostById(comment.postId);
      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(
            postId: post.id,
            currentUser: _resolvedCurrentUser,
            userName: comment.username.isEmpty ? 'Unknown User' : comment.username,
            postContent: post.body,
            date: 'Just now',
            numOfLikes: post.likes,
            avatar: null,
            postImage: null,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this post. Please try again.')),
      );
    } finally {
      if (mounted) setState(() => _isOpeningPost = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_NotifData>(
      future: _notifFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CustomLoader(color: FB_DARK_PRIMARY)),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: CustomFont(
                text: 'Could not load notifications. Pull to refresh or try again later.',
                fontSize: 14,
                color: Colors.grey,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final _NotifData data = snapshot.data!;
        final List<Comment> comments = data.comments;

        if (comments.isEmpty) {
          return Center(
            child: CustomFont(text: 'No notifications yet.', fontSize: 14, color: Colors.grey),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.only(top: 10, bottom: 10),
          itemCount: comments.length,
          separatorBuilder: (context, index) => const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(height: 1),
          ),
          itemBuilder: (context, index) {
            final Comment comment = comments[index];
            final User? author = data.usersById[comment.userId];

            return GestureDetector(
              onTap: () => _openComment(comment),
              child: notif.Notification(
                avatar: (author != null && author.image.isNotEmpty)
                    ? NetworkImage(author.image)
                    : null,
                name: author?.fullName ??
                    (comment.username.isEmpty ? 'Unknown User' : comment.username),
                post: 'Commented',
                description: comment.body,
                date: 'Just now',
              ),
            );
          },
        );
      },
    );
  }
}
