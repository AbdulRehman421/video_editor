// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class SlowMotionScreen extends StatefulWidget {
  const SlowMotionScreen({super.key});

  @override
  State<SlowMotionScreen> createState() => _SlowMotionScreenState();
}

class _SlowMotionScreenState extends State<SlowMotionScreen> {
  double rangeStart = 0.3;
  double rangeEnd = 0.7;
  double startSlider = 0.0;
  double endSlider = 1.0;
  String selectedSpeed = '0.5x';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        centerTitle: true,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Slow Motion'),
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
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  height: 250.h,
                  decoration: BoxDecoration(color: Colors.grey.shade800, borderRadius: BorderRadius.circular(16.r)),
                  child: Stack(
                    children: [
                      // Video placeholder
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: Colors.grey.shade700,
                          child: Icon(Icons.image, size: 60.sp, color: Colors.grey.shade600),
                        ),
                      ),
                      // Play button
                      Center(
                        child: Container(
                          padding: EdgeInsets.all(20.w),
                          decoration: BoxDecoration(
                            color: kPrimaryDark.withOpacity(0.8),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Icon(Icons.play_arrow, color: Colors.white, size: 36.sp),
                        ),
                      ),
                      // Time indicator (top right)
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
                      // Duration indicator (bottom right)
                      Positioned(
                        bottom: 12.h,
                        right: 12.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: kPrimaryLight.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.slow_motion_video, color: Colors.white, size: 14.sp),
                              SizedBox(width: 4.w),
                              AppText(text: '49.02', fontSize: 11, fontWeight: FontWeight.w600),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Slo-Mo Speed Badge (top left)
                Positioned(
                  top: 12.h,
                  left: 28.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(20.r)),
                    child: AppText(text: '0.5x Speed', fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: kPrimaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: kWhite70.withOpacity(0.2)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    // Slow Motion Range Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: 'Slow Motion Range',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.left,
                          ),
                          AppText(text: '00:08.45', fontSize: 12, color: Colors.white70),
                        ],
                      ),
                    ),
                    SizedBox(height: 8.h),

                    // Range Timeline
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(text: 'Start', fontSize: 11, color: Colors.white70),
                          AppText(text: '00:00.00', fontSize: 11, color: Colors.white70),
                          AppText(text: '00:05.45', fontSize: 11, color: Colors.white70),
                          AppText(text: '00:14.45', fontSize: 11, color: Colors.white70),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // Range Slider Visualization
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: kPrimaryDark.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Stack(
                          children: [
                            // Selected range highlight
                            Positioned(
                              left: rangeStart * (1.sw - 32.w),
                              right: (1 - rangeEnd) * (1.sw - 32.w),
                              child: Container(
                                height: 40.h,
                                decoration: BoxDecoration(
                                  color: kPrimaryLight.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                              ),
                            ),
                            Center(
                              child: AppText(text: '0.5x', fontSize: 14, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Start Time Slider
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8.w),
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
                                value: startSlider,
                                onChanged: (value) => setState(() => startSlider = value),
                                activeColor: kPrimaryLight,
                                inactiveColor: Colors.white30,
                                thumbColor: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          AppText(text: '00:08.00', fontSize: 11, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),

                    SizedBox(height: 8.h),

                    // End Time Slider
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8.w),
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
                                value: endSlider,
                                onChanged: (value) => setState(() => endSlider = value),
                                activeColor: kPrimaryLight,
                                inactiveColor: Colors.white30,
                                thumbColor: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          AppText(text: '00:22.00', fontSize: 11, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Slow Motion Speed Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: 'Slow Motion Speed',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: 16.h),

            // Speed Options
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  buildSpeedOption('0.25x', 'Ultra Slow'),
                  SizedBox(width: 12.w),
                  buildSpeedOption('0.5x', 'Half Speed'),
                  SizedBox(width: 12.w),
                  buildSpeedOption('0.75x', 'Moderate'),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Slow Motion Segment Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(14.w),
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
                              Icon(Icons.play_circle_outline, color: Colors.white, size: 16.sp),
                              SizedBox(width: 6.w),
                              AppText(
                                text: 'SlowMo Segment',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                textAlign: TextAlign.left,
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(text: '00:14.00', fontSize: 11, color: Colors.white70),
                              AppText(text: '00:28.00', fontSize: 11, color: Colors.white70),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(14.w),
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
                              Icon(Icons.timelapse, color: Colors.white, size: 16.sp),
                              SizedBox(width: 6.w),
                              AppText(
                                text: 'Added Time',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                textAlign: TextAlign.left,
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          AppText(
                            text: '+00:14.00',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: kPrimaryLight,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Apply/Save Button
            GestureDetector(
              onTap: () {},
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: kPrimaryLight.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: kWhite70.withOpacity(0.2)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: AppText(text: 'Apply', fontSize: 16),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Epic Slow Motion Effects Card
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
                    children: [AppText(text: 'Sponsored', fontSize: 10, textAlign: TextAlign.left)],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: 'Epic Slow Motion Effects',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.left,
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                          decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(8.r)),
                          child: AppText(text: 'Upgrade', fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  AppText(
                    text: 'Capture every detail in dramatic slow-mo',
                    fontSize: 11,
                    color: Colors.white70,
                    textAlign: TextAlign.left,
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

  Widget buildSpeedOption(String speed, String label) {
    final isSelected = selectedSpeed == speed;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedSpeed = speed),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isSelected ? kPrimaryLight.withOpacity(0.3) : kPrimaryDark.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: kWhite70.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Icon(Icons.motion_photos_on, color: Colors.white, size: 28.sp),
              SizedBox(height: 8.h),
              AppText(text: speed, fontSize: 16, fontWeight: FontWeight.w700),
              SizedBox(height: 2.h),
              AppText(text: label, fontSize: 10, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}
