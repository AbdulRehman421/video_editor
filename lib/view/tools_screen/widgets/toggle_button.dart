import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class ToggleButton extends StatelessWidget {
  final bool isOn;
  final VoidCallback? onTap;

  const ToggleButton({super.key, required this.isOn, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(color: kWhite.withOpacity(0.3), borderRadius: BorderRadius.circular(20.r)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(text: isOn ? 'ON' : 'OFF', fontSize: 12, fontWeight: FontWeight.w600),
            SizedBox(width: 4.w),
            Container(
              width: 14.w,
              height: 14.h,
              decoration: BoxDecoration(color: isOn ? kWhite : kWhite.withOpacity(0.5), shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }
}
