// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

Widget dropdownItem({
  required IconData icon,
  required String label,
  required String value,
  required List<String> options,
  required ValueChanged<String?> onChanged,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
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
        DropdownButton<String>(
          value: value,
          icon: Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20.sp),
          underline: const SizedBox(), // Remove default underline
          dropdownColor: kPrimaryDark.withOpacity(0.9),
          style: TextStyle(color: Colors.white70, fontSize: 13.sp, fontWeight: FontWeight.w400),
          onChanged: onChanged,
          items: options.map<DropdownMenuItem<String>>((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: AppText(text: option, fontSize: 13, color: Colors.white70),
            );
          }).toList(),
        ),
        SizedBox(width: 8.w),
      ],
    ),
  );
}
