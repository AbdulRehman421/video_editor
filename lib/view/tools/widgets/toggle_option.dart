import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

Widget buildToggleOption({
  required IconData icon,
  required String title,
  required bool value,
  required ValueChanged<bool> onChanged,
}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    decoration: BoxDecoration(color: kPrimaryLight.withOpacity(0.3), borderRadius: BorderRadius.circular(12.r)),
    child: Row(
      children: [
        Icon(icon, color: kWhite, size: 20.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: AppText(text: title, fontSize: 14, fontWeight: FontWeight.w500, textAlign: TextAlign.left),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.white,
          activeTrackColor: kPrimaryLight,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: Colors.grey.shade400,
        ),
      ],
    ),
  );
}
