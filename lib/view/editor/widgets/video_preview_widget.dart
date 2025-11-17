// lib/view/editor/widgets/editing_video_widgets.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/controllers/video_editing_provider.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:video_player/video_player.dart';

Widget videoPreview(BuildContext context, VideoEditingProvider controller) {
  return Container(
    margin: EdgeInsets.all(16.w),
    height: 230.h,
    decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(16.r)),
    child: Stack(
      children: [
        // Video Player
        ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: controller.videoController != null && controller.videoController!.value.isInitialized
              ? VideoPlayer(controller.videoController!)
              : Container(
                  color: Colors.grey.shade400,
                  child: Center(
                    child: AppText(
                      text: controller.errorMessage ?? 'Loading video...',
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
        // Ratio Buttons
        Positioned(
          top: 12.h,
          right: 12.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
            decoration: BoxDecoration(color: kPrimaryDark.withOpacity(0.8), borderRadius: BorderRadius.circular(8.r)),
            child: Row(
              children: [
                ratioButton('16:9', true),
                SizedBox(width: 4.w),
                ratioButton('1:1', false),
                SizedBox(width: 4.w),
                ratioButton('9:16', false),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget playButton(BuildContext context, VideoEditingProvider controller) {
  return Center(
    child: GestureDetector(
      onTap: controller.togglePlayPause,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(shape: BoxShape.circle, color: kPrimaryLight),
        child: Icon(controller.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 24.sp),
      ),
    ),
  );
}

Widget timeline(BuildContext context, VideoEditingProvider controller) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16.w),
    child: Row(
      children: [
        AppText(
          text: _formatDuration(controller.currentPosition.toInt()),
          fontSize: 12,
          color: Colors.white.withOpacity(0.7),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderThemeData(
              trackHeight: 4.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
            ),
            child: Slider(
              value: controller.videoController != null && controller.videoController!.value.isInitialized
                  ? controller.currentPosition / controller.videoController!.value.duration.inSeconds.toDouble()
                  : 0.0,
              onChanged: (value) {
                controller.seekTo(value);
              },
              activeColor: kPrimaryLight,
              inactiveColor: Colors.white.withOpacity(0.3),
            ),
          ),
        ),
        AppText(
          text: controller.videoController != null && controller.videoController!.value.isInitialized
              ? _formatDuration(controller.videoController!.value.duration.inSeconds)
              : '0:00',
          fontSize: 12,
          color: Colors.white.withOpacity(0.7),
        ),
      ],
    ),
  );
}

Widget ratioButton(String ratio, bool isActive) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: isActive ? kPrimaryLight : Colors.transparent,
      borderRadius: BorderRadius.circular(6.r),
    ),
    child: AppText(text: ratio, fontSize: 11, fontWeight: FontWeight.w500),
  );
}

String _formatDuration(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secs = (seconds % 60).toString().padLeft(2, '0');
  return '$minutes:$secs';
}
