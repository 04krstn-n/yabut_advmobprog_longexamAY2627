import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;

  final ImageProvider avatar;
  final ImageProvider? postImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.avatar,
    this.postImage,
    this.numOfLikes = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // header that consists avatar + name + date
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundImage: avatar,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(width: 3),
                        Icon(
                          Icons.public,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 8),

            // Post text content
            Text(
              postContent,
              style: TextStyle(
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
            ),

            // Post Image if exists
            if (postImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Image(
                  image: postImage!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),

            SizedBox(height: 10),

            // widgets like, comment, share
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.thumb_up_off_alt, color: FB_DARK_PRIMARY, size:25),
                  label: CustomFont(
                    text: "$numOfLikes",
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY, 
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.chat_bubble_outline, color: FB_DARK_PRIMARY, size: 25),
                  label: CustomFont(
                    text: "Comment",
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
                          color: const Color(0xFFF7F2FA),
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

            CustomFont(
                    text: 'Most relevant ▼' ,
                    fontSize: ScreenUtil().setSp(12),
                    textAlign: TextAlign.right,
                    color: FB_DARK_PRIMARY, ),

            SizedBox(
                    height: ScreenUtil().setHeight(10),
                  ),

            Row(
              
                    children: [
                      CircleAvatar(
                        radius: ScreenUtil().setSp(15),
                        backgroundImage: avatar,
                      ),
                      SizedBox(
                        width: ScreenUtil().setWidth(10),
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                        alignment: Alignment.centerLeft,
                        height: ScreenUtil().setHeight(25),
                        width: ScreenUtil().setWidth(330),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.all(
                            Radius.circular(ScreenUtil().setSp(10))),
                        ),
                        child: CustomFont(
                          text: 'Write a comment...',
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey),
                
                        ),
                    ],  
                  ),
                  SizedBox(
                    height: ScreenUtil().setHeight(10),
                  ),
                  CustomFont(
                    text: 'View Comments',
                    fontSize: ScreenUtil().setSp(12),
                    fontWeight: FontWeight.bold,
                    color: Colors.black, ),
          ],
        ),
      ),
    );
  }
}
