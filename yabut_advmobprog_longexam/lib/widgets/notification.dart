import '../widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    this.avatar,
    required this.name,
    required this.post,
    required this.description,
    this.postImage,
    required this.date,
  });

  final ImageProvider? avatar;
  final String name;
  final String post;
  final String description;
  final ImageProvider? postImage;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setSp(10),
        vertical: ScreenUtil().setSp(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar with fallback icon
          CircleAvatar(
            radius: ScreenUtil().setSp(14),
            backgroundColor: Colors.grey[200],
            foregroundImage: avatar,
            child: avatar == null 
                ? Icon(Icons.person, color: Colors.grey) 
                : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                const SizedBox(height: 2),
                CustomFont(
                  text: post,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
                const SizedBox(height: 2),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                // Only show this block if there is a post image
                if (postImage != null) ...[
                  SizedBox(height: ScreenUtil().setSp(6)),
                  Container(
                    width: double.infinity,
                    height: ScreenUtil().setSp(100),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: postImage!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
