import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yabut_mobprog/widgets/custom_font.dart';

// ignore: must_be_immutable
class CustomButton extends StatefulWidget {
  /// EXISTING
  late String buttonType;
  late String buttonName;
  late Color fontColor;
  late Color outlineColor;
  late dynamic onPressed;

  /// NEW (for PostCard compatibility)
  double? height;
  double? width;
  String? text;
  VoidCallback? onTap;

  CustomButton({
    super.key,
    this.buttonType = 'elevated',
    this.buttonName = '',
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    this.onPressed,

    // NEW
    this.height,
    this.width,
    this.text,
    this.onTap,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    widget.buttonType = widget.buttonType.toLowerCase();

    // 🔁 ALIAS HANDLING (PostCard support)
    final String displayText =
        widget.text ?? widget.buttonName;

    final VoidCallback? action =
        widget.onTap ?? widget.onPressed;

    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: widget.width != null
          ? 0
          : ScreenUtil().setWidth(30),
      vertical: widget.height != null
          ? 0
          : ScreenUtil().setHeight(10),
    );

    final Size? fixedSize = (widget.width != null || widget.height != null)
        ? Size(
            widget.width ?? double.infinity,
            widget.height ?? 40.h,
          )
        : null;

    if (widget.buttonType == 'outlined') {
      return OutlinedButton(
        onPressed: action,
        style: OutlinedButton.styleFrom(
          padding: padding,
          fixedSize: fixedSize,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: widget.outlineColor),
        ),
        child: CustomFont(
          text: displayText,
          fontSize: ScreenUtil().setSp(12),
          color: widget.fontColor,
        ),
      );
    }

    if (widget.buttonType == 'text') {
      return TextButton(
        onPressed: action,
        style: TextButton.styleFrom(
          padding: padding,
          fixedSize: fixedSize,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: CustomFont(
          text: displayText,
          fontSize: ScreenUtil().setSp(12),
          color: widget.fontColor,
        ),
      );
    }

    return ElevatedButton(
      onPressed: action,
      style: ElevatedButton.styleFrom(
        padding: padding,
        fixedSize: fixedSize,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: CustomFont(
        text: displayText,
        fontSize: ScreenUtil().setSp(12),
        color: widget.fontColor,
      ),
    );
  }
}
