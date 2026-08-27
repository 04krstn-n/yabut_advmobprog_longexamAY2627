import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yabut_mobprog/screens/notification_screen.dart';
import 'package:yabut_mobprog/screens/profile_screen.dart';
import 'package:yabut_mobprog/screens/settings_screen.dart';
import '../constants.dart';
import '../screens/newsfeed_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  String getAppBarTitle(String userName) {
    if (_selectedIndex == 0) return "Kaycebook";
    if (_selectedIndex == 1) return "Notifications";
    if (_selectedIndex == 2) return userName;
    return "Kaycebook";
  }

  @override
  Widget build(BuildContext context) {
    final String displayName = ModalRoute.of(context)!.settings.arguments as String? ?? "Guest User";

    return Scaffold(
      appBar: AppBar(
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomFont(
          text: getAppBarTitle(displayName),
          fontSize: ScreenUtil().setSp(25),
          color: _selectedIndex == 0 
              ? const Color(0xFF9B7EBD)  
              : const Color(0xFF7F55B1),
          fontFamily: _selectedIndex == 0 ? 'Klavika' : 'Frutiger', 
          fontWeight: _selectedIndex == 0 ? FontWeight.w700 : FontWeight.w500,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, size: 24.sp),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        // Enhancement 3: ProfileScreen will now correctly inherit arguments via the Navigator
        children: const <Widget>[
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(), 
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: true,
        showUnselectedLabels: true,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: FB_PRIMARY,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}