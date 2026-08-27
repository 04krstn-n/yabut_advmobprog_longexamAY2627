import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants.dart';
import 'custom_loader.dart';

/// --------------------------------------------------
/// SIMPLE TEXT DIALOG (ERROR / INFO)
/// --------------------------------------------------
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

/// --------------------------------------------------
/// IMAGE PREVIEW DIALOG (NON-MAXIMIZED + CLOSE ICON)
/// --------------------------------------------------
void customShowImageDialog(
  BuildContext context, {
  String? imageUrl,        // network image
  String? assetPath,       // local asset
  ImageProvider? provider, // optional ImageProvider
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
            // ✅ Image container (NOT full screen)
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

/// --------------------------------------------------
/// DYNAMIC IMAGE HANDLER
/// --------------------------------------------------
Widget _buildDynamicImage({
  String? imageUrl,
  String? assetPath,
  ImageProvider? provider,
}) {
  // 1️⃣ ImageProvider (avatar, memory, etc.)
  if (provider != null) {
    return Image(
      image: provider,
      fit: BoxFit.contain,
    );
  }

  // 2️⃣ Asset image
  if (assetPath != null && assetPath.trim().isNotEmpty) {
    return Image.asset(
      assetPath,
      fit: BoxFit.contain,
    );
  }

  // 3️⃣ Network image (Cached)
  if (imageUrl != null && imageUrl.trim().isNotEmpty) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.contain, // ✅ NOT stretched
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

  // 4️⃣ Fallback
  return const Center(
    child: Icon(
      Icons.image_not_supported,
      color: Colors.grey,
      size: 44,
    ),
  );
}
