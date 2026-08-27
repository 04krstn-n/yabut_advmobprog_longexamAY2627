import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../screens/detail_screen.dart';
import 'dart:math';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    // Enhancement 3: Extract the name passed from Login or Register
    final String displayName = ModalRoute.of(context)!.settings.arguments as String? ?? "Guest User";

    return Scaffold( 
      body: DefaultTabController(
        length: 3,
        child: Container(
          color: Colors.white,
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
                          const CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage("https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR"),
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
                      // Enhancement 3: Profile Name displays the dynamic name
                      CustomFont(
                        text: displayName, 
                        fontSize: ScreenUtil().setSp(20),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      SizedBox(height: ScreenUtil().setHeight(5)),
                      Row(
                        children: [
                          CustomFont(
                            text: '465',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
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
                            color: Colors.black,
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
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'About',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomFont(
                        text: 'Photos',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: ScreenUtil().setHeight(2000),
                  child: TabBarView(
                    children: [
                      ProfilePostsTab(currentUserName: displayName), 
                      aboutMeTab(),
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

class ProfilePostsTab extends StatelessWidget {
  final String currentUserName;
  const ProfilePostsTab({super.key, required this.currentUserName});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> profilePosts = [
      {
        "userName": currentUserName,
        "actionText": " updated her cover photo.",
        "avatarUrl": "https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR", // network avatar //DONE
        "postContent": "Lezgoo",
        "date": "Oct 4, 2023",
        "numOfLikes": 340,
        "imageUrl": "https://drive.google.com/uc?export=view&id=1RtIhi8sZoYdC2AfsLroNWWvUbezLksNX", // network post image //DONE
      },
      {
        "userName": currentUserName,
        "avatarUrl": "https://drive.google.com/uc?export=view&id=1fkLoRlKcEdobP06iwty0PIG4CJ27PSaR",
        "postContent": "Hello World!",
        "date": "Oct 11",
        "numOfLikes": Random().nextInt(100),
        // no post image
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: profilePosts.length,
      itemBuilder: (context, index) {
        final post = profilePosts[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: post["userName"],
                  postContent: post["postContent"],
                  date: post["date"]?.toString() ?? "Just now",
                  numOfLikes: post["numOfLikes"],
                  avatar: post["avatar"],
                  postImage: post["postImage"],
                ),
              ),
            );
          },
          child: PostCard(
          userName: post["userName"],
          actionText: post["actionText"],
          profileImageUrl: post["avatarUrl"],
          postContent: post["postContent"],
          date: post["date"],
          numOfLikes: post["numOfLikes"],
          imageUrl: post["imageUrl"],
        )
        );
      },
    );
  }
}

Widget aboutMeTab() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomFont(
          text: 'Details',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        SizedBox(height: ScreenUtil().setHeight(10)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
          decoration: BoxDecoration(
            color: Colors.white,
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
                        color: Colors.black,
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
                        color: Colors.black,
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
                        color: Colors.black,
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
                    color: Colors.black,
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