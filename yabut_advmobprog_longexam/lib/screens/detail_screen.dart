// ignore_for_file: avoid_print

import '../constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/comment.dart'; 
import '../models/user.dart';
import '../services/comment_service.dart'; 
import '../widgets/custom_font.dart';
import '../widgets/custom_loader.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final ImageProvider? avatar;
  final ImageProvider? postImage;
  final int? postId;
  final User? currentUser;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    required this.avatar,
    required this.postImage,
    this.postId,
    this.currentUser,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;

  final CommentService _commentService = CommentService();
  final TextEditingController _commentController = TextEditingController();
  List<Comment> _comments = [];
  bool _isLoadingComments = false;
  bool _isPostingComment = false;
  String? _commentsError;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;

    // added a feature where it only fetch comments when it have a real postId for enhancement 3
    if (widget.postId != null) {
      _loadComments();
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  // added a function to render all comments based on each post from dummyjson for enhancement 3
  Future<void> _loadComments() async {
    setState(() {
      _isLoadingComments = true;
      _commentsError = null;
    });

    try {
      final comments = await _commentService.getCommentsByPostId(widget.postId!);
      if (!mounted) return;
      setState(() => _comments = comments);
    } catch (e) {
      if (!mounted) return;
      setState(() => _commentsError = 'Could not load comments. Pull to retry.');
    } finally {
      if (mounted) setState(() => _isLoadingComments = false);
    }
  }

  // added a feature to make the like button clickable for enhancement 3 and updates the
  // count locally since it is just made locally not in the dummyjson
  Future<void> _toggleCommentLike(int index) async {
    final Comment comment = _comments[index];
    final int newLikes = comment.likes + 1;

    setState(() => _comments[index] = comment.copyWith(likes: newLikes));

    try {
      await _commentService.updateCommentLikes(comment.id, newLikes);
    } catch (_) {
    }
  }


  // added a feature to add comments on each post for enhancement 3
  Future<void> _submitComment() async {
    final String body = _commentController.text.trim();
    if (body.isEmpty || widget.postId == null) return;

    if (widget.currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in again before commenting.')),
      );
      return;
    }

    setState(() => _isPostingComment = true);

    try {
      final Comment newComment = await _commentService.addComment(
        postId: widget.postId!,
        body: body,
        userId: widget.currentUser!.id,
      );

      if (!mounted) return;
      setState(() {
        _comments.insert(0, newComment);
        _commentController.clear();
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not post comment. Please try again.')),
      );
    } finally {
      if (mounted) setState(() => _isPostingComment = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              (widget.postImage == null)
                  ? SizedBox(
                      height: ScreenUtil().setHeight(0),
                    )
                  : Image(image: widget.postImage!),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setSp(14),
                      backgroundColor: Colors.grey[200],
                      foregroundImage: widget.avatar,
                      child: widget.avatar == null 
                          ? Icon(Icons.person, size: ScreenUtil().setSp(16), color: Colors.grey) 
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.more_horiz),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20)),
                alignment: Alignment.centerLeft,
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(30)),
              Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          likes++;
                        });
                      },
                      icon: const Icon(
                        Icons.thumb_up,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: likes == 0 ? 'Like' : likes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationY(3.1416),
                            child: Icon(
                              Icons.reply,
                              color: FB_DARK_PRIMARY,
                              size: 25,
                            ),
                          ),
                          Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationY(3.1416),
                            child: Icon(
                              Icons.reply,
                              color: Color(0xFFF7F2FA),
                              size: 13,
                            ),
                          ),
                        ],
                      ),
                      label: CustomFont(
                        text: "Share",
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ],
                ),
              ),

              // added a feature for the comments section, only rendered for real dummyjson posts for enhancement 3
              if (widget.postId != null) ...[
                Divider(),
                _buildCommentsSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommentsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: ScreenUtil().setHeight(10)),
          CustomFont(
            text: 'Comments',
            fontSize: ScreenUtil().setSp(16),
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),

          if (_isLoadingComments)
            Padding(
              padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(20)),
              child: Center(child: CustomLoader(color: FB_DARK_PRIMARY)),
            )
          else if (_commentsError != null)
            CustomFont(
              text: _commentsError!,
              fontSize: ScreenUtil().setSp(13),
              color: Colors.grey,
            )
          else if (_comments.isEmpty)
            CustomFont(
              text: 'No comments yet. Be the first to comment!',
              fontSize: ScreenUtil().setSp(13),
              color: Colors.grey,
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _comments.length,
              itemBuilder: (context, index) => _buildCommentTile(index),
            ),

          SizedBox(height: ScreenUtil().setHeight(15)),
          _buildAddCommentField(),
          SizedBox(height: ScreenUtil().setHeight(15)),
        ],
      ),
    );
  }

  // added a feature for one comment row and a clickable like button for enhancement 3
  Widget _buildCommentTile(int index) {
    final Comment comment = _comments[index];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(14),
            backgroundColor: Colors.grey[200],
            child: Icon(Icons.person, size: ScreenUtil().setSp(16), color: Colors.grey),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: comment.username.isEmpty ? 'Anonymous' : comment.username,
                    fontSize: ScreenUtil().setSp(13),
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(4)),
                  CustomFont(
                    text: comment.body,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black87,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          // added a feature for the like button to be clickable for enhancement 3
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => _toggleCommentLike(index),
            child: Padding(
              padding: EdgeInsets.all(ScreenUtil().setWidth(6)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.thumb_up_alt_outlined, size: ScreenUtil().setSp(16), color: FB_DARK_PRIMARY),
                  CustomFont(
                    text: '${comment.likes}',
                    fontSize: ScreenUtil().setSp(11),
                    color: FB_DARK_PRIMARY,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCommentField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _commentController,
            enabled: !_isPostingComment,
            decoration: InputDecoration(
              hintText: 'Write a comment...',
              contentPadding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(14),
                vertical: ScreenUtil().setHeight(8),
              ),
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(width: ScreenUtil().setWidth(8)),
        _isPostingComment
            ? SizedBox(
                width: ScreenUtil().setSp(22),
                height: ScreenUtil().setSp(22),
                child: CustomLoader(color: FB_DARK_PRIMARY, size: 22),
              )
            : IconButton(
                icon: const Icon(Icons.send, color: FB_DARK_PRIMARY),
                onPressed: _submitComment,
              ),
      ],
    );
  }
}
