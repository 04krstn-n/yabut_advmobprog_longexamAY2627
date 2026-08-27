import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? actionText;

  // Old (local) support
  final ImageProvider? avatar;
  final ImageProvider? postImage;

  // New (network) support
  final String? profileImageUrl;
  final String? imageUrl;

  // Ads support (for carousel)
  final bool isAds;
  final String? adsMarket;
  final VoidCallback? onAdsTap;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.actionText,
    this.avatar,
    this.postImage,
    this.profileImageUrl,
    this.imageUrl,
    this.isAds = false,
    this.adsMarket,
    this.onAdsTap,
  });

  bool get _hasNetworkPostImage =>
      imageUrl != null && imageUrl!.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    // For carousel ads: remove action buttons + remove comment section
    final bool showActionsRow = !isAds;
    final bool showCommentSection = !isAds;

    return Card(
      margin: EdgeInsets.all(10.sp),
      child: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header (avatar + name + date)
            Row(
              children: [
                _Avatar(
                  radius: 18.sp,
                  avatar: avatar,
                  profileImageUrl: profileImageUrl,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: userName,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          if (actionText != null && actionText!.isNotEmpty) ...[
                            const TextSpan(text: " "),
                            TextSpan(
                              text: actionText!,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          date,
                          style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                        ),
                        SizedBox(width: 3.w),
                        Icon(Icons.public, size: 15.sp, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 8.h),

            // Post text
            Text(
              postContent,
              style: TextStyle(fontSize: 13.sp, color: Colors.black),
            ),

            // Post image (local or network) + loading indicator for network
            if (postImage != null || _hasNetworkPostImage) ...[
              SizedBox(height: 8.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.sp),
                child: SizedBox(
                  height: isAds ? 180.h : 220.h,
                  width: double.infinity,
                  child: postImage != null
                      ? Image(
                          image: postImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imageErrorBox(),
                        )
                      : Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: Colors.grey.shade200,
                              alignment: Alignment.center,
                              child: SizedBox(
                                width: 28.sp,
                                height: 28.sp,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: FB_DARK_PRIMARY,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (_, __, ___) => _imageErrorBox(),
                        ),
                ),
              ),
            ],

            SizedBox(height: 10.h),

            // Like/Comment/Share (REMOVED for carousel ads)
            if (showActionsRow)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.thumb_up_off_alt,
                      color: FB_DARK_PRIMARY,
                      size: 22.sp,
                    ),
                    label: CustomFont(
                      text: "$numOfLikes",
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      color: FB_DARK_PRIMARY,
                      size: 22.sp,
                    ),
                    label: CustomFont(
                      text: "Comment",
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(3.1416),
                      child: Icon(
                        Icons.reply,
                        color: FB_DARK_PRIMARY,
                        size: 22.sp,
                      ),
                    ),
                    label: CustomFont(
                      text: "Share",
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),

            // Bottom ads CTA (ONLY shown for isAds)
            if (isAds) ...[
              SizedBox(height: 6.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "MORE DETAILS",
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        if (adsMarket != null && adsMarket!.trim().isNotEmpty)
                          Text(
                            adsMarket!,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 36.h,
                    width: 52.w,
                    child: ElevatedButton(
                      onPressed: onAdsTap ?? () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FB_DARK_PRIMARY,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.sp),
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_forward,
                        size: 18.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],

            // Comment section (REMOVED for carousel ads) + overflow-safe (Expanded)
            if (showCommentSection) ...[
              CustomFont(
                text: 'Most relevant ▼',
                fontSize: 12.sp,
                textAlign: TextAlign.right,
                color: FB_DARK_PRIMARY,
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  _Avatar(
                    radius: 15.sp,
                    avatar: avatar,
                    profileImageUrl: profileImageUrl,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 10.sp),
                      alignment: Alignment.centerLeft,
                      height: 32.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10.sp),
                      ),
                      child: CustomFont(
                        text: 'Write a comment...',
                        fontSize: 11.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              CustomFont(
                text: 'View Comments',
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _imageErrorBox() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Text(
        "Image failed to load",
        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
      ),
    );
  }
}

class _Avatar extends StatefulWidget {
  final double radius;
  final ImageProvider? avatar;
  final String? profileImageUrl;

  const _Avatar({
    required this.radius,
    this.avatar,
    this.profileImageUrl,
  });

  @override
  State<_Avatar> createState() => _AvatarState();
}

class _AvatarState extends State<_Avatar> {
  bool _isLoading = false;
  ImageStream? _imageStream;
  ImageStreamListener? _listener;

  bool get _hasNetworkAvatar =>
      widget.profileImageUrl != null &&
      widget.profileImageUrl!.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _setupImageListener();
  }

  @override
  void didUpdateWidget(covariant _Avatar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.profileImageUrl != widget.profileImageUrl ||
        oldWidget.avatar != widget.avatar) {
      _removeListener();
      _setupImageListener();
    }
  }

  void _setupImageListener() {
    // Local avatar → no ring
    if (widget.avatar != null || !_hasNetworkAvatar) {
      _isLoading = false;
      return;
    }

    _isLoading = true;

    final ImageProvider provider =
        NetworkImage(widget.profileImageUrl!);

    _imageStream = provider.resolve(const ImageConfiguration());

    _listener = ImageStreamListener(
      (image, synchronousCall) {
        if (!mounted) return;
        setState(() => _isLoading = false);
      },
      onError: (exception, stackTrace) {
        if (!mounted) return;
        setState(() => _isLoading = false);
      },
    );

    _imageStream!.addListener(_listener!);
  }

  void _removeListener() {
    if (_imageStream != null && _listener != null) {
      _imageStream!.removeListener(_listener!);
    }
  }

  @override
  void dispose() {
    _removeListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.radius * 2;

    // LOCAL avatar
    if (widget.avatar != null) {
      return CircleAvatar(
        radius: widget.radius,
        backgroundImage: widget.avatar,
        backgroundColor: Colors.grey.shade300,
      );
    }

    // NO avatar
    if (!_hasNetworkAvatar) {
      return CircleAvatar(
        radius: widget.radius,
        backgroundColor: Colors.grey.shade300,
        child: Icon(Icons.person, size: widget.radius, color: Colors.white),
      );
    }

    // NETWORK avatar + OUTER RING (correct behavior)
    return SizedBox(
      width: size + 6,
      height: size + 6,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (_isLoading)
            SizedBox(
              width: size + 6,
              height: size + 6,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: FB_DARK_PRIMARY,
              ),
            ),

          CircleAvatar(
            radius: widget.radius,
            backgroundColor: Colors.grey.shade300,
            backgroundImage: NetworkImage(widget.profileImageUrl!),
          ),
        ],
      ),
    );
  }
}

