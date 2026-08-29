import 'package:flutter/material.dart';
import '../constants.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;

  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  ThemeData get lightTheme => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: FB_PRIMARY,
        cardColor: Colors.white,
        dividerColor: Colors.grey[300],
        colorScheme: ColorScheme.light(
          primary: FB_PRIMARY,
          secondary: FB_SECONDARY,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: FB_PRIMARY,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black),
          bodySmall: TextStyle(color: Colors.black87),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      );

  ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: FB_DARK_PRIMARY,
        cardColor: Colors.grey[850],
        dividerColor: Colors.grey[700],
        colorScheme: ColorScheme.dark(
          primary: FB_DARK_PRIMARY,
          secondary: FB_SECONDARY,
          surface: Colors.grey[900]!,
          onSurface: Colors.white,
        ),
        appBarTheme: ThemeData.dark().appBarTheme.copyWith(
              backgroundColor: Colors.grey[900],
              foregroundColor: Colors.white,
              elevation: 2,
            ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white70),
        ),
        iconTheme: const IconThemeData(color: Colors.white70),
      );

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void setDark(bool value) {
    if (_isDark == value) return;
    _isDark = value;
    notifyListeners();
  }
}
