import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class ApplyButton extends StatelessWidget {
  const ApplyButton({super.key, this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(color: kPrimaryLight.withOpacity(0.3), borderRadius: BorderRadius.circular(20.r)),
        child: AppText(text: 'Apply', fontWeight: FontWeight.w500),
      ),
    );
  }
}
