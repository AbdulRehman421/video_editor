// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/tools/widgets/toggle_option.dart';

class ReverseVideoScreen extends StatefulWidget {
  const ReverseVideoScreen({super.key});

  @override
  State<ReverseVideoScreen> createState() => _ReverseVideoScreenState();
}

class _ReverseVideoScreenState extends State<ReverseVideoScreen> {
  bool keepAudioInReverse = true;
  bool muteOriginalAudio = false;
  String selectedSpeed = '1x';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        centerTitle: true,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Reverse Video'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ApplyButton(onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player Section
            Container(
              margin: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.pink.shade200, width: 3),
              ),
              child: Column(
                children: [
                  // Video Info Bar
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: kPrimaryLight.withOpacity(0.2),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10.r), topRight: Radius.circular(10.r)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(4.r)),
                          child: Row(
                            children: [
                              Icon(Icons.play_arrow, color: Colors.white, size: 16.sp),
                              SizedBox(width: 4.w),
                              AppText(text: 'Reverse Mode', fontSize: 10, fontWeight: FontWeight.w500),
                            ],
                          ),
                        ),
                        SizedBox(width: 8.w),
                        AppText(text: '1080 x 61.33', fontSize: 12, fontWeight: FontWeight.w600, color: kPrimaryDark),
                        Spacer(),
                        AppText(text: '00:00 / 00:30', fontSize: 10, fontWeight: FontWeight.w500, color: kPrimaryDark),
                      ],
                    ),
                  ),
                  // Video Preview
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: 200.h,
                        decoration: BoxDecoration(color: Colors.grey.shade300),
                        child: Center(
                          child: Icon(Icons.image, size: 60.sp, color: Colors.grey.shade400),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(color: kPrimaryLight, shape: BoxShape.circle),
                        child: Icon(Icons.play_arrow, color: Colors.white, size: 32.sp),
                      ),
                    ],
                  ),
                  // Progress Bar
                  Container(
                    height: 4.h,
                    color: Colors.grey.shade300,
                    child: Row(
                      children: [
                        Expanded(flex: 3, child: Container(color: kPrimaryLight)),
                        Expanded(flex: 7, child: Container(color: Colors.grey.shade300)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Reverse Options Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: 'Reverse Options',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: 12.h),

            // Keep Audio in Reverse
            buildToggleOption(
              icon: Icons.volume_up,
              title: 'Keep Audio in Reverse',
              value: keepAudioInReverse,
              onChanged: (val) => setState(() => keepAudioInReverse = val),
            ),

            // Mute Original Audio
            buildToggleOption(
              icon: Icons.volume_off,
              title: 'Mute Original Audio',
              value: muteOriginalAudio,
              onChanged: (val) => setState(() => muteOriginalAudio = val),
            ),

            // Playback Speed
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: kPrimaryDark.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.speed, color: kPrimaryLight, size: 20.sp),
                      SizedBox(width: 8.w),
                      AppText(text: 'Playback Speed', fontSize: 14, fontWeight: FontWeight.w500),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      speedOption('0.5x'),
                      SizedBox(width: 12.w),
                      speedOption('1x'),
                      SizedBox(width: 12.w),
                      speedOption('2x'),
                    ],
                  ),
                ],
              ),
            ),

            // Reversed Timeline Preview
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: AppText(
                text: 'Reversed Timeline Preview',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: 8.h),

            // Timeline Thumbnails
            Container(
              height: 60.h,
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Container(
                    width: 50.w,
                    margin: EdgeInsets.only(right: 4.w),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4.r),
                      border: Border.all(color: kPrimaryLight.withOpacity(0.5), width: 2),
                    ),
                    child: Icon(Icons.image, size: 24.sp, color: Colors.grey.shade400),
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),

            // Reverse & Save Button
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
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
                    Icon(Icons.download, color: Colors.white, size: 20.sp),
                    SizedBox(width: 8.w),
                    AppText(text: 'Reverse & Save', fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(width: 8.w),
                    AppText(text: '🎬', fontSize: 16),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),

            // Time Reversal Effects
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: kPrimaryDark.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: 'Time Reversal Effects',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 4.h),
                      AppText(
                        text: 'Create mind-bending reverse videos',
                        fontSize: 11,
                        color: Colors.white70,
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: kPrimaryLight.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: AppText(text: 'Learn More', fontSize: 12, fontWeight: FontWeight.w500),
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

  Widget speedOption(String speed) {
    final isSelected = selectedSpeed == speed;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedSpeed = speed),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected ? kPrimaryLight.withOpacity(0.3) : Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: isSelected ? kPrimaryLight : Colors.white30, width: 1.5),
          ),
          child: AppText(text: speed, fontSize: 14, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500),
        ),
      ),
    );
  }
}
