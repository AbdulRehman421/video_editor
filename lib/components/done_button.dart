import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class DoneButton extends StatelessWidget {
  const DoneButton({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(10.r)),
        child: Row(
          children: [
            Icon(Icons.check, color: Colors.white, size: 16.sp),
            SizedBox(width: 4.w),
            AppText(text: 'Done', fontSize: 14, fontWeight: FontWeight.w600),
          ],
        ),
      ),
    );
  }
}
