import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yabut_mobprog/screens/notification_screen.dart';
import 'package:yabut_mobprog/screens/profile_screen.dart';
import 'package:yabut_mobprog/screens/settings_screen.dart';
import '../constants.dart';
import '../models/user.dart'; 
import '../screens/newsfeed_screen.dart';
import '../services/auth_service.dart'; 
import '../widgets/custom_font.dart';

// changed home screen to Stateful so it can load the logged-in user (persisted by AuthService) for both enhancement 1 and 2
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  final AuthService _authService = AuthService();
  User? _currentUser; 

  @override
  void initState() {
    super.initState();
    _loadCurrentUser(); 
  }

  Future<void> _loadCurrentUser() async {
    final User? user = await _authService.getSavedUser();
    if (!mounted) return;
    setState(() => _currentUser = user);
  }

  String getAppBarTitle(String userName) {
    if (_selectedIndex == 0) return "Kaycebook";
    if (_selectedIndex == 1) return "Notifications";
    if (_selectedIndex == 2) return userName; 
    return "Kaycebook";
  }

  @override
  Widget build(BuildContext context) {
    final String displayName = _currentUser?.fullName ??
        (ModalRoute.of(context)!.settings.arguments as String? ?? "Guest User");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_DARK_PRIMARY,
        shadowColor: Color.fromARGB(255, 226, 221, 232),
        elevation: 2,
        title: CustomFont(
          text: getAppBarTitle(displayName), 
          fontSize: ScreenUtil().setSp(25),
          color: FB_TEXT_COLOR_WHITE,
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
        // changed the const to non-const, since profile screen needs the loaded user passed in to fetch posts by userId for enhancement 2
        children: <Widget>[
          const NewsFeedScreen(),
          const NotificationScreen(),
          ProfileScreen(currentUser: _currentUser),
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
        selectedItemColor: FB_DARK_PRIMARY,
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