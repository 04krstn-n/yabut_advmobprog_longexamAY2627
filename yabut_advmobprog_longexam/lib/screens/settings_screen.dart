import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../services/auth_service.dart'; 
import '../widgets/custom_text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // added a "sign out" button which confirms with the user to clear the session, then sends them back to /login for enhancement 2
  Future<void> _signOut(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Sign Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await AuthService().logout();

    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Settings',
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                child: Row(
                  children: [
                    Icon(
                      themeProvider.isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 25.sp,
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: CustomText(
                        text: themeProvider.isDark
                            ? 'Dark Mode Enabled'
                            : 'Light Mode Enabled',
                        fontSize: 16.sp,
                      ),
                    ),
                    Switch(
                      value: themeProvider.isDark,
                      onChanged: (value) {
                        themeProvider.setDark(value);
                      },
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12.h), 

            // added the sign out card/button for enhancement 2
            Card(
              margin: EdgeInsets.zero,
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.red, size: 25.sp),
                title: CustomText(
                  text: 'Sign Out',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                onTap: () => _signOut(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
