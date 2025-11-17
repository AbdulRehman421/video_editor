// lib/view/editor/widgets/export_video_widgets.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

Widget buildVideoPreview(String thumbnailPath, bool isExporting) {
  return Container(
    width: double.infinity,
    height: 200.h,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      boxShadow: [BoxShadow(color: kPrimaryLight.withOpacity(0.3), blurRadius: 20, spreadRadius: 2)],
    ),
    child: Stack(
      children: [
        // Video Thumbnail
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            image: DecorationImage(
              image: AssetImage(thumbnailPath), // Use provided thumbnail path
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Play button overlay
        if (!isExporting)
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: Colors.black.withOpacity(0.3)),
            child: Center(
              child: Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(color: kPrimaryLight.withOpacity(0.8), shape: BoxShape.circle),
                child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 30.w),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget buildExportProgress(bool isExporting, Animation<double> progressAnimation) {
  return Column(
    children: [
      // Progress indicator with animation
      Container(
        width: double.infinity,
        height: 12.h,
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10.r)),
        child: AnimatedBuilder(
          animation: progressAnimation,
          builder: (context, child) {
            return Stack(
              children: [
                // Background
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
                // Progress
                Container(
                  width: double.infinity * progressAnimation.value,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    gradient: LinearGradient(
                      colors: [kPrimaryLight, kPrimaryDark],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      SizedBox(height: 16.h),
      // Status text
      AppText(
        text: isExporting
            ? 'Exporting... ${(progressAnimation.value * 100).toStringAsFixed(0)}%'
            : 'Export Complete! 🎉',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white.withOpacity(0.9),
      ),
      SizedBox(height: 8.h),
      AppText(
        text: isExporting ? 'Please wait while we process your video' : 'Your video is ready to share',
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: Colors.white.withOpacity(0.7),
      ),
    ],
  );
}

Widget buildShareButtons(void Function(String) shareToPlatform) {
  final socialPlatforms = [
    {'name': 'TikTok', 'icon': Icons.music_note_rounded, 'color': Colors.black},
    {'name': 'Instagram', 'icon': Icons.camera_alt_rounded, 'color': Color(0xFFE4405F)},
    {'name': 'Facebook', 'icon': Icons.facebook_rounded, 'color': Color(0xFF1877F2)},
    {'name': 'YouTube', 'icon': Icons.play_circle_fill_rounded, 'color': Color(0xFFFF0000)},
    {'name': 'Twitter', 'icon': Icons.chat_bubble_rounded, 'color': Color(0xFF1DA1F2)},
    {'name': 'WhatsApp', 'icon': Icons.chat_rounded, 'color': Color(0xFF25D366)},
  ];

  return Column(
    children: [
      AppText(text: 'Share to Social Media', fontSize: 18, fontWeight: FontWeight.bold),
      SizedBox(height: 20.h),
      Wrap(
        spacing: 16.w,
        runSpacing: 16.h,
        children: socialPlatforms.map((platform) {
          return Column(
            children: [
              GestureDetector(
                onTap: () => shareToPlatform(platform['name'] as String),
                child: Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: platform['color'] as Color,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: (platform['color'] as Color).withOpacity(0.4), blurRadius: 10, spreadRadius: 2),
                    ],
                  ),
                  child: Icon(platform['icon'] as IconData, color: Colors.white, size: 24.w),
                ),
              ),
              SizedBox(height: 8.h),
              AppText(text: platform['name'] as String, fontSize: 12, fontWeight: FontWeight.w500),
            ],
          );
        }).toList(),
      ),
    ],
  );
}

Widget buildActionButtons(bool exportComplete, void Function() saveToGallery, void Function() shareVideo) {
  return Row(
    children: [
      // Save to Gallery
      Expanded(
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.w),
          ),
          child: TextButton(
            onPressed: exportComplete ? saveToGallery : null,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.download_rounded, size: 20.w),
                SizedBox(width: 8.w),
                AppText(text: 'Save', fontSize: 16, fontWeight: FontWeight.w600),
              ],
            ),
          ),
        ),
      ),
      SizedBox(width: 16.w),
      // Share Button
      Expanded(
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            gradient: LinearGradient(
              colors: [kPrimaryLight, kPrimaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [BoxShadow(color: kPrimaryLight.withOpacity(0.4), blurRadius: 15, spreadRadius: 2)],
          ),
          child: TextButton(
            onPressed: exportComplete ? shareVideo : null,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share_rounded, size: 20.w),
                SizedBox(width: 8.w),
                AppText(text: 'Share', fontSize: 16, fontWeight: FontWeight.w600),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
