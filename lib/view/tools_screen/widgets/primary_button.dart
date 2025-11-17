import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? textColor;

  const PrimaryButton({super.key, required this.label, this.icon, this.onTap, this.backgroundColor, this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? kPurpleMedium.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, color: textColor ?? kWhite, size: 20.sp), SizedBox(width: 6.w)],
            AppText(
              text: label,
              fontSize: 13,
              // fontWeight: FontWeight.w600,
              color: textColor ?? kWhite,
            ),
          ],
        ),
      ),
    );
  }
}
