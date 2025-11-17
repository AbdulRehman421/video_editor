// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String duration;
  final String image;
  final bool isSelected;
  final bool isPremium;
  final VoidCallback onTap;

  const VideoCard({
    super.key,
    required this.title,
    required this.duration,
    required this.image,
    required this.isSelected,
    required this.isPremium,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: isSelected ? kPrimaryLight : Colors.transparent, width: 3),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(image, fit: BoxFit.cover),
              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                  ),
                ),
              ),
              // Premium Badge
              if (isPremium)
                Positioned(
                  top: 6.h,
                  left: 6.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                    decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(10.r)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 10.sp),
                        SizedBox(width: 2.w),
                        AppText(text: 'Premium', fontSize: 8, fontWeight: FontWeight.w600),
                      ],
                    ),
                  ),
                ),
              // Selected Checkmark
              if (isSelected)
                Positioned(
                  top: 6.h,
                  right: 6.w,
                  child: Container(
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(color: kPrimaryLight, shape: BoxShape.circle),
                    child: Icon(Icons.check, color: Colors.white, size: 14.sp),
                  ),
                ),
              // Plus Icon (when not selected)
              if (!isSelected)
                Positioned(
                  top: 6.h,
                  right: 6.w,
                  child: Container(
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                    child: Icon(Icons.add, color: Colors.white, size: 16.sp),
                  ),
                ),
              // Title and Duration
              Positioned(
                bottom: 6.h,
                left: 6.w,
                right: 6.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppText(text: title, fontSize: 11, fontWeight: FontWeight.w600, textAlign: TextAlign.left),
                    SizedBox(height: 2.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: AppText(text: duration, fontSize: 9, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
