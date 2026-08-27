import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants.dart';
import 'custom_loader.dart';

void customDialog(
  BuildContext context, {
  required title,
  required content,
}) {
  AlertDialog alertDialog = AlertDialog(
    title: Text(title),
    content: Text(content),
    actions: <Widget>[
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: FB_DARK_PRIMARY,
          foregroundColor: Colors.white,
        ),
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Okay'),
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}

void customShowImageDialog(
  BuildContext context, {
  String? imageUrl,       
  String? assetPath,     
  ImageProvider? provider,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.sp),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12.sp, 14.sp, 12.sp, 14.sp),
              child: SizedBox(
                height: 280.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.sp),
                  child: _buildDynamicImage(
                    imageUrl: imageUrl,
                    assetPath: assetPath,
                    provider: provider,
                  ),
                ),
              ),
            ),

            // ✅ Close button
            Positioned(
              top: 6.sp,
              right: 6.sp,
              child: Material(
                color: Colors.transparent,
                child: IconButton(
                  splashRadius: 18,
                  icon: Icon(
                    Icons.close,
                    size: 22.sp,
                    color: Colors.black,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildDynamicImage({
  String? imageUrl,
  String? assetPath,
  ImageProvider? provider,
}) {
  if (provider != null) {
    return Image(
      image: provider,
      fit: BoxFit.contain,
    );
  }

  if (assetPath != null && assetPath.trim().isNotEmpty) {
    return Image.asset(
      assetPath,
      fit: BoxFit.contain,
    );
  }

  if (imageUrl != null && imageUrl.trim().isNotEmpty) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.contain, 
      placeholder: (_, __) => Center(
        child: CustomLoader(
          color: FB_DARK_PRIMARY,
          size: 34,
        ),
      ),
      errorWidget: (_, __, ___) => Center(
        child: Icon(
          Icons.error,
          color: Colors.red,
          size: 44.sp,
        ),
      ),
    );
  }

  return const Center(
    child: Icon(
      Icons.image_not_supported,
      color: Colors.grey,
      size: 44,
    ),
  );
}
