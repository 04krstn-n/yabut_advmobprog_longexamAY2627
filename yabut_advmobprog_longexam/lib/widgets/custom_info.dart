import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';

class CustomInfo extends StatelessWidget {
  final String message;
  final IconData icon;
  final VoidCallback? onRetry;
  final String retryLabel;

  const CustomInfo({
    super.key,
    required this.message,
    this.icon = Icons.info_outline,
    this.onRetry,
    this.retryLabel = 'Retry',
  });

  const CustomInfo.empty({
    super.key,
    required this.message,
  })  : icon = Icons.inbox_outlined,
        onRetry = null,
        retryLabel = 'Retry';

  const CustomInfo.error({
    super.key,
    required this.message,
    this.onRetry,
  })  : icon = Icons.error_outline,
        retryLabel = 'Retry';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: ScreenUtil().setHeight(40),
        horizontal: ScreenUtil().setWidth(20),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 32.sp, color: Colors.grey),
            SizedBox(height: 8.h),
            CustomFont(
              text: message,
              fontSize: 13.sp,
              color: Colors.grey,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 10.h),
              TextButton(
                onPressed: onRetry,
                child: Text(retryLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}