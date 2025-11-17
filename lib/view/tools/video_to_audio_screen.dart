// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/done_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class VideoToAudioScreen extends StatefulWidget {
  const VideoToAudioScreen({super.key});

  @override
  State<VideoToAudioScreen> createState() => _VideoToAudioScreenState();
}

class _VideoToAudioScreenState extends State<VideoToAudioScreen> {
  String selectedFormat = 'MP3';
  bool highQuality = true;
  double startTrim = 0.0;
  double endTrim = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        elevation: 0,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Video to Audio'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: DoneButton(onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            // Audio Extraction Badge
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: kPrimaryLight.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.music_note, color: Colors.white, size: 14.sp),
                    SizedBox(width: 6.w),
                    AppText(text: 'Audio Extraction', fontSize: 12, fontWeight: FontWeight.w500),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // Video Preview with Waveform
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              height: 220.h,
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(16.r)),
              child: Stack(
                children: [
                  // Video Background
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.grey.shade900,
                      child: Icon(Icons.image, size: 60.sp, color: Colors.grey.shade700),
                    ),
                  ),
                  // Play Button
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        color: kPrimaryDark.withOpacity(0.8),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Icon(Icons.play_arrow, color: Colors.white, size: 32.sp),
                    ),
                  ),
                  // Waveform at bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 50.h,
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(40, (index) {
                          final heights = [0.3, 0.5, 0.7, 0.9, 0.6, 0.4, 0.8, 0.5];
                          return Container(
                            width: 3.w,
                            height: 30.h * heights[index % heights.length],
                            margin: EdgeInsets.symmetric(horizontal: 1.w),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(2.r),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  // Time indicator
                  Positioned(
                    top: 12.h,
                    right: 12.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: AppText(text: '00:00 / 00:30', fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ),
                  // Download icon
                  Positioned(
                    bottom: 12.h,
                    right: 12.w,
                    child: Icon(Icons.download, color: Colors.white, size: 24.sp),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // Timeline Progress
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  AppText(text: '00:00', fontSize: 11, color: Colors.white70),
                  Expanded(
                    child: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 3.h,
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
                      ),
                      child: Slider(
                        value: 0.0,
                        onChanged: (value) {},
                        activeColor: kPrimaryLight,
                        inactiveColor: Colors.white30,
                        thumbColor: Colors.white,
                      ),
                    ),
                  ),
                  AppText(text: '00:30', fontSize: 11, color: Colors.white70),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Audio Extraction Settings
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: 'Audio Extraction Settings',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: 12.h),

            // Format Selection
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(text: 'Format', textAlign: TextAlign.left),
            ),
            SizedBox(height: 12.h),

            // Format Options
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  formatOption('MP3', 'UniversalFormat', Icons.music_note),
                  SizedBox(width: 12.w),
                  formatOption('WAV', 'Lossless quality', Icons.graphic_eq),
                  SizedBox(width: 12.w),
                  formatOption('AAC', 'High efficiency', Icons.high_quality),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // High Quality Toggle
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: kPrimaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: kWhite70.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.high_quality, color: kWhite, size: 20.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: 'High Quality',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 2.h),
                        AppText(
                          text: 'Maximizes bitrate for best audio',
                          fontSize: 11,
                          color: Colors.white70,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: highQuality,
                    onChanged: (val) => setState(() => highQuality = val),
                    activeColor: Colors.white,
                    activeTrackColor: kPrimaryLight,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: Colors.grey.shade400,
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Trim Audio Range
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(text: 'Trim Audio Range', fontSize: 14, textAlign: TextAlign.left),
            ),
            SizedBox(height: 12.h),

            // Start Time
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: kPrimaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: kWhite70.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  AppText(text: 'Start from: 00:00:00:00:30', fontSize: 13, color: Colors.white70),
                  Spacer(),
                  AppText(text: '00:30', fontSize: 13, fontWeight: FontWeight.w600),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: kPrimaryLight.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: AppText(text: '- MS', fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),

            // Start Slider
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: kPrimaryLight.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(Icons.content_cut, color: Colors.white, size: 16.sp),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 6.h,
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
                      ),
                      child: Slider(
                        value: startTrim,
                        onChanged: (value) => setState(() => startTrim = value),
                        activeColor: kPrimaryLight,
                        inactiveColor: Colors.white30,
                        thumbColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AppText(text: '00:30', fontSize: 12, fontWeight: FontWeight.w600),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // End Slider
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: kPrimaryLight.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(Icons.content_cut, color: Colors.white, size: 16.sp),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 6.h,
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
                      ),
                      child: Slider(
                        value: endTrim,
                        onChanged: (value) => setState(() => endTrim = value),
                        activeColor: kPrimaryLight,
                        inactiveColor: Colors.white30,
                        thumbColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AppText(text: '00:30', fontSize: 12, fontWeight: FontWeight.w600),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Extract Audio Button
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Color(0xFFF0ABFC),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: kWhite70.withOpacity(0.2)),
              ),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryLight.withOpacity(0.3),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.headphones, color: Colors.white, size: 20.sp),
                    SizedBox(width: 8.w),
                    AppText(text: 'Extract Audio', fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(width: 8.w),
                    Icon(Icons.music_note_outlined, color: kWhite),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Premium Audio Tools
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: kPrimaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: kWhite70.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(text: 'Sponsored', fontSize: 11, color: Colors.white),
                            AppText(
                              text: 'Premium Audio Tools',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                        decoration: BoxDecoration(color: Color(0xFFF0ABFC), borderRadius: BorderRadius.circular(10.r)),
                        child: AppText(text: 'Upgrade', fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  AppText(text: 'Extract studio-quality audio tracks', fontSize: 11, color: Colors.white70),
                ],
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget formatOption(String format, String description, IconData icon) {
    final isSelected = selectedFormat == format;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedFormat = format),
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: isSelected ? kPrimaryLight.withOpacity(0.3) : kPrimaryDark.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: kPrimaryLight, width: 2),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 24.sp),
              SizedBox(height: 6.h),
              AppText(text: format, fontSize: 13, fontWeight: FontWeight.w600),
              SizedBox(height: 2.h),
              AppText(text: description, fontSize: 9, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false, home: VideoToAudioScreen());
      },
    ),
  );
}
