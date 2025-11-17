// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.deepPurple, scaffoldBackgroundColor: const Color(0xFF1A0F2E)),
          home: const FastMotionScreen(),
        );
      },
    );
  }
}

class FastMotionScreen extends StatefulWidget {
  const FastMotionScreen({super.key});

  @override
  State<FastMotionScreen> createState() => _FastMotionScreenState();
}

class _FastMotionScreenState extends State<FastMotionScreen> {
  double selectedSpeed = 2.0;
  bool keepAudioPitch = false;
  double startTime = 20.0;
  double endTime = 30.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryLight,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kPrimaryLight,
        title: AppbarTitle(title: 'Fast Motion'),
        actions: [ApplyButton(onTap: () {})],
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10.h),
              // Video Preview
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  height: 180.h,
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12.r)),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 60.w,
                          height: 60.h,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                          child: Icon(Icons.play_arrow, color: Colors.black, size: 36.sp),
                        ),
                      ),
                      Positioned(
                        top: 12.h,
                        left: 12.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB794F6),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.bolt, color: Colors.white, size: 14.sp),
                              SizedBox(width: 4.w),
                              AppText(
                                text: '2x Sprint',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 12.h,
                        right: 12.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: AppText(
                            text: '00:30:08',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              // Fast Motion Range
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: kPrimaryDark.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: kWhite70.withOpacity(0.2), width: 1.w),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: 'Fast Motion Range',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              textAlign: TextAlign.start,
                            ),
                            AppText(text: '00:20:00', fontSize: 14, color: Colors.white70),
                          ],
                        ),

                        SizedBox(height: 12.h),
                        // Speed indicator
                        Container(
                          width: double.infinity,
                          color: kPrimaryDark.withOpacity(0.4),
                          child: Center(
                            child: Container(
                              width: 100.w,
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                              decoration: BoxDecoration(color: kPrimaryDark.withOpacity(0.5)),
                              child: Center(
                                child: AppText(
                                  text: '2x',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        // Time sliders
                        timeSlider('Start', startTime, Colors.purple[300]!),
                        SizedBox(height: 10.h),
                        timeSlider('End', endTime, Colors.purple[300]!),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              // Fast Motion Speed
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Fast Motion Speed',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSpeedButton('1.5x', 1.5),
                        _buildSpeedButton('2x', 2.0),
                        _buildSpeedButton('3x', 3.0),
                        _buildSpeedButton('4x', 4.0),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // Keep Audio Pitch
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: kPrimaryDark.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.music_note, color: Colors.white70, size: 20.sp),
                          SizedBox(width: 12.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: 'Keep Audio Pitch',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(height: 2.h),
                              AppText(
                                text: 'Maintain original pitch at higher speed',
                                fontSize: 10,
                                color: kWhite,
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Switch(
                        value: keepAudioPitch,
                        onChanged: (value) {
                          setState(() {
                            keepAudioPitch = value;
                          });
                        },
                        activeThumbColor: const Color(0xFFB794F6),
                        activeTrackColor: const Color(0xFFB794F6).withOpacity(0.5),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 14.h),

              // Time Saved
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: kPrimaryDark.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(text: 'Fast Motion Segment', fontSize: 12, color: kWhite, textAlign: TextAlign.start),
                          SizedBox(height: 4.h),
                          AppText(
                            text: '00:20:00 - 00:10:00',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppText(text: 'Time Saved', fontSize: 12, color: Colors.white70, textAlign: TextAlign.end),
                          SizedBox(height: 4.h),
                          AppText(
                            text: '-00:10:00',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFFB794F6),
                            textAlign: TextAlign.end,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Apply Button
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Container(
                  width: double.infinity,
                  height: 50.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [kPinkAccent.withOpacity(0.7), Color(0xFF9F7AEA)]),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.bolt, color: Colors.white, size: 20.sp),
                      SizedBox(width: 8.w),
                      AppText(
                        text: 'Apply Fast Motion',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.bolt, color: Colors.white, size: 20.sp),
                    ],
                  ),
                ),
              ),
            
            ],
          ),
        ),
      ),
    );
  }

  Widget timeSlider(String label, double value, Color color) {
    return Row(
      children: [
        Container(
          width: 55,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6.r)),
          child: AppText(
            text: label,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: SliderTheme(
            data: SliderThemeData(
              activeTrackColor: kWhite,
              inactiveTrackColor: kBlack,
              thumbColor: kWhite,
              overlayColor: color.withOpacity(0.2),
              trackHeight: 4.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
            ),
            child: Slider(
              value: value,
              min: 0,
              max: 60,
              onChanged: (newValue) {
                setState(() {
                  if (label == 'Start') {
                    startTime = newValue;
                  } else {
                    endTime = newValue;
                  }
                });
              },
            ),
          ),
        ),
        SizedBox(width: 12.w),
        AppText(
          text: '00:${value.toInt().toString().padLeft(2, '0')}:00',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ],
    );
  }

  Widget _buildSpeedButton(String speed, double value) {
    final isSelected = selectedSpeed == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSpeed = value;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [kPrimaryDark, kPrimaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : kPrimaryDark.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected ? Border.all(color: kWhite70.withOpacity(0.3), width: 1.w) : null,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.bolt, color: Colors.white, size: 24.sp),
              SizedBox(height: 4.h),
              AppText(text: speed, fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
              SizedBox(height: 2.h),
              AppText(text: 'Fast Swift', fontSize: 10, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}
