// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

Widget switchItem({
  required IconData icon,
  required String label,
  required bool value,
  required ValueChanged<bool> onChanged,
}) {
  return Container(
    padding: EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.1),
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
    ),
    child: Row(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(12.r)),
          child: Icon(icon, color: Colors.white, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: AppText(text: label, fontSize: 14, fontWeight: FontWeight.w500, textAlign: TextAlign.left),
        ),
        Switch(value: value, onChanged: onChanged, activeThumbColor: kWhite, activeTrackColor: kBlack),
      ],
    ),
  );
}
