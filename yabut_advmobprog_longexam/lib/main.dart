import 'package:yabut_mobprog/screens/home_screen.dart';
import 'package:yabut_mobprog/screens/login_screen.dart';
import 'package:yabut_mobprog/screens/register_screen.dart';
import 'package:yabut_mobprog/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';

void main() => runApp(const YabutFacebook());

class YabutFacebook extends StatelessWidget {
  const YabutFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return ScreenUtilInit(
            designSize: const Size(412, 715),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, child) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Facebook Replication',
                theme: themeProvider.lightTheme,
                darkTheme: themeProvider.darkTheme,
                themeMode: themeProvider.themeMode,
                initialRoute: '/splash',
                routes: {
                  '/home': (context) => const HomeScreen(),
                  '/login': (context) => const LogInScreen(),
                  '/register': (context) => const RegisterScreen(),
                  '/splash': (context) => const SplashScreen(),
                },
              );
            },
          );
        },
      ),
    );
  }
}
