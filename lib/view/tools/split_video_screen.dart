// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class SplitVideoScreen extends StatefulWidget {
  const SplitVideoScreen({super.key});

  @override
  State<SplitVideoScreen> createState() => _SplitVideoScreenState();
}

class _SplitVideoScreenState extends State<SplitVideoScreen> {
  double sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        elevation: 0,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Split Video'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ApplyButton(onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            // Video Preview Section
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.green.shade300, width: 3),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: Stack(
                  children: [
                    // Video Thumbnail
                    Container(
                      height: 300.h,
                      decoration: BoxDecoration(color: Colors.grey.shade800),
                      child: Stack(
                        children: [
                          // Placeholder for video
                          Center(
                            child: Icon(Icons.image, size: 80.sp, color: Colors.grey.shade600),
                          ),
                          // Play button
                          Center(
                            child: Container(
                              padding: EdgeInsets.all(20.w),
                              decoration: BoxDecoration(color: kPrimaryDark.withOpacity(0.8), shape: BoxShape.circle),
                              child: Icon(Icons.play_arrow, color: Colors.white, size: 40.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Top overlay with segment info
                    Positioned(
                      top: 12.h,
                      left: 12.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(20.r)),
                        child: AppText(text: 'Segment 1 Beginning', fontSize: 11, fontWeight: FontWeight.w500),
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
                        child: AppText(text: '00:00:00', fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            // Timeline with Split Markers
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: kPrimaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: 'Timeline with Split Markers', fontSize: 12, textAlign: TextAlign.left),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(text: 'Zoom', fontSize: 12, color: Colors.white70, textAlign: TextAlign.left),
                        Row(
                          children: [
                            AppText(text: '00:00:00', fontSize: 11, color: Colors.white70),
                            SizedBox(width: 8.w),
                            AppText(text: '/', fontSize: 11, color: Colors.white70),
                            SizedBox(width: 8.w),
                            AppText(text: '00:08:00', fontSize: 11, color: Colors.white70),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    // Timeline slider
                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 8.h,
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.r),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: 20.r),
                      ),
                      child: Slider(
                        value: sliderValue,
                        onChanged: (value) {
                          setState(() {
                            sliderValue = value;
                          });
                        },
                        activeColor: kPrimaryLight,
                        inactiveColor: Colors.white30,
                        thumbColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            // Split Controls Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: 'Split Controls',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: 12.h),

            // Add Split Point Button
            // Add Split Point & Undo Button Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  // Add Split Point Button
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(color: Color(0xFFF0ABFC), borderRadius: BorderRadius.circular(12.r)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.content_cut, color: Colors.white, size: 20.sp),
                            SizedBox(width: 8.w),
                            AppText(text: 'Add Split Point', fontSize: 15, fontWeight: FontWeight.w600),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 12.w),

                  // Undo Button
                  Expanded(
                    flex: 1,
                    child: TextButton.icon(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        backgroundColor: kPrimaryLight.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          side: BorderSide(color: Colors.white24),
                        ),
                      ),
                      icon: Icon(Icons.undo, color: Colors.white70, size: 18.sp),
                      label: AppText(text: 'Undo', fontSize: 13, color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            // Split & Save Button
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFF0ABFC),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cut, color: Colors.white, size: 20.sp),
                    SizedBox(width: 8.w),
                    AppText(text: 'Split & Save', fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(width: 8.w),
                    AppText(text: '✂️', fontSize: 16),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            // Precision Video Splitting Card
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: kPrimaryDark.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [AppText(text: 'Sponsored', fontSize: 10, textAlign: TextAlign.left)],
                        ),
                        SizedBox(height: 4.h),
                        AppText(
                          text: 'Precision Video Splitting',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 4.h),
                        AppText(
                          text: 'Cut your videos with frame accuracy',
                          fontSize: 11,
                          color: Colors.white70,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                    decoration: BoxDecoration(color: Color(0xFFF0ABFC), borderRadius: BorderRadius.circular(20.r)),
                    child: AppText(text: 'Pro Tools', fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
          ],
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
        return MaterialApp(debugShowCheckedModeBanner: false, home: SplitVideoScreen());
      },
    ),
  );
}
