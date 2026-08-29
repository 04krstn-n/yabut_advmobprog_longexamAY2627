import 'package:flutter/material.dart'; 
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../services/auth_service.dart'; 
import '../widgets/custom_loader.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService(); 

  @override
  void initState() {
    super.initState();
    _resolveStartDestination(); 
  }

  // made the app instantiate to /home if a session was previously saved, otherwise to /login
  // and added short minimum delay is kept so the splash branding is visible for enhancement 1
  Future<void> _resolveStartDestination() async {
    final bool loggedInFuture = await _authService.isLoggedIn();
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.popAndPushNamed(
      context,
      loggedInFuture ? '/home' : '/login',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(30),
        height: ScreenUtil().screenHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/kayceebook_logo.png'),
            SizedBox(height: ScreenUtil().setHeight(120)),

            CustomLoader(
              color: FB_DARK_PRIMARY,
              size: 38,
            ),
          ],
        ),
      ),
    );
  }
}
