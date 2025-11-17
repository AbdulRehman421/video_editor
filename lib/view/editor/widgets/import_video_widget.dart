// lib/view/editor/widgets/import_video_widgets.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/show_loading.dart';
import 'package:glitch_video_editor/controllers/import_video_provider.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:photo_manager/photo_manager.dart';

Widget buildTab(String title, bool isActive) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: isActive ? Colors.white.withOpacity(0.15) : Colors.transparent,
      borderRadius: BorderRadius.circular(20.r),
      border: Border.all(color: isActive ? Colors.white.withOpacity(0.3) : Colors.transparent),
    ),
    child: Row(
      children: [
        Icon(
          title == 'Gallery'
              ? Icons.photo_library_outlined
              : title == 'Files'
              ? Icons.folder_outlined
              : Icons.cloud_outlined,
          color: Colors.white,
          size: 16.sp,
        ),
        SizedBox(width: 6.w),
        AppText(text: title, fontSize: 13, fontWeight: FontWeight.w500),
      ],
    ),
  );
}

Widget videoThumbnail(BuildContext context, VideoProvider videoProvider, AssetEntity video, int index) {
  bool isSelected = videoProvider.selectedVideos.contains(video);
  List<Color> gradients = [
    Color(0xFFFFB6C1),
    Color(0xFF9370DB),
    Color(0xFF4169E1),
    Color(0xFF87CEEB),
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
  ];

  return GestureDetector(
    onTap: () {
      videoProvider.toggleVideoSelection(video);
    },
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [gradients[index % gradients.length], gradients[index % gradients.length].withOpacity(0.6)],
        ),
      ),
      child: Stack(
        children: [
          // Thumbnail
          FutureBuilder<Widget>(
            future: _thumbnailWidget(video),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return ClipRRect(borderRadius: BorderRadius.circular(12.r), child: snapshot.data!);
              }
              return ShowLoading();
            },
          ),
          // Play Icon
          Center(
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withOpacity(0.5)),
              child: Icon(Icons.play_arrow, color: Colors.white, size: 24.sp),
            ),
          ),
          // Duration
          Positioned(
            bottom: 8.h,
            right: 8.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.7), borderRadius: BorderRadius.circular(4.r)),
              child: AppText(text: _formatDuration(video.duration), fontSize: 10, fontWeight: FontWeight.w500),
            ),
          ),
          // Selection Indicator
          Positioned(
            top: 8.h,
            right: 8.w,
            child: Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? kPrimaryLight : Colors.white.withOpacity(0.3),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: isSelected ? Icon(Icons.check, color: Colors.white, size: 16.sp) : null,
            ),
          ),
        ],
      ),
    ),
  );
}

Future<Widget> _thumbnailWidget(AssetEntity video) async {
  final thumbnailData = await video.thumbnailDataWithSize(const ThumbnailSize(200, 200));
  if (thumbnailData != null) {
    return Image.memory(thumbnailData, fit: BoxFit.cover, width: double.infinity, height: double.infinity);
  }
  return Container(color: Colors.grey);
}

String _formatDuration(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secs = (seconds % 60).toString().padLeft(2, '0');
  return '$minutes:$secs';
}
