import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import '../screens/detail_screen.dart';
import 'dart:math';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "avatar": const AssetImage('assets/images/avatar2.jpg'),
        "name": "Chelsea Mae",
        "post": "Posted",
        "description": "Kicking off the holiday season with ICpEP-NCR!",
        "postImage": const AssetImage("assets/images/owl.jpg"),
      },
      {
        "name": "Kiel Bistro",
        "post": "Posted",
        "description": "Came back from the dead :p",
        "numOfLikes": Random().nextInt(90),
        "date": "Dec 20",
      },
      {
        "avatar": const AssetImage('assets/images/avatar4.png'),
        "name": "Ella Ramirez",
        "post": "Posted",
        "description": "Back to work! Preparing requirements for school",
        "numOfLikes": Random().nextInt(90),
        "date": "Dec 15",
      },
      {
        "avatar": null,
        "name": "Sahlee Co",
        "post": "Posted",
        "description": "Enjoying the last event of the year!",
        "postImage": const AssetImage("assets/images/player.png"),
        "numOfLikes": Random().nextInt(90),
        "date": "Dec 10",
      },
      {
        "avatar": const AssetImage('assets/images/avatar6.png'),
        "name": "Jane Nunez",
        "post": "Posted",
        "description": "Good morning everyone!",
        "numOfLikes": Random().nextInt(90),
        "date": "Dec 8",
      },
      {
        "avatar": null,
        "name": "Aubrey Santos",
        "post": "Posted",
        "description": "Christmas is near, Happy Holidays!!!",
        "numOfLikes": Random().nextInt(90),
        "date": "Dec 2",
      },
      {
        "avatar": const AssetImage('assets/images/avatar7.png'),
        "name": "Mark Villanueva",
        "post": "Posted",
        "description": "Great job, everyone! Keep it up.",
        "numOfLikes": Random().nextInt(90),
        "date": "Nov 28",
      },
      {
        "avatar": null,
        "name": "Janelle Cruz",
        "post": "Posted",
        "description": "Everything is possible with him!",
        "numOfLikes": Random().nextInt(90),
        "date": "Nov 21",
      },
      {
        "avatar": const AssetImage('assets/images/avatar9.png'),
        "name": "Rico Hernandez",
        "post": "Posted",
        "description": "I miss my daughter. Can't wait to see her again.",
        "numOfLikes": Random().nextInt(90),
        "date": "Nov 4",
      },
      {
        "avatar": null,
        "name": "Kath Dizon",
        "post": "Posted",
        "description": "MUMUYO Check this brand out, everyone! ",
        "numOfLikes": Random().nextInt(90),
        "date": "Nov 1",
      },
    ];

    return ListView.separated(
      padding: EdgeInsets.only(top: 10, bottom: 10),
      itemCount: notifications.length,
      separatorBuilder: (context, index) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Divider(height: 1),
      ),
      itemBuilder: (context, index) {
  final n = notifications[index];

  return GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: n["name"] as String,
          postContent: n["description"] as String,
          date: n["date"]?.toString() ?? "Just now",
          numOfLikes: 0,
          avatar: n["avatar"] as ImageProvider?,
          postImage: n["postImage"] as ImageProvider?,
        ),
      ),
    );
  },
  child: notif.Notification(
    avatar: n["avatar"] as ImageProvider?,
    name: n["name"] as String,
    post: n["post"] as String,
    description: n["description"] as String,
    postImage: n["postImage"] as ImageProvider?,
    date: n["date"]?.toString() ?? "Just now",
  ),
);

      },
    );
  }
}