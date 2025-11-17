import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class MuteVideoScreen extends StatefulWidget {
  const MuteVideoScreen({super.key});

  @override
  State<MuteVideoScreen> createState() => _MuteVideoScreenState();
}

class _MuteVideoScreenState extends State<MuteVideoScreen> {
  bool isMuted = false;
  double volumeLevel = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Mute Video'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ApplyButton(onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Video Preview Section
              Container(
                height: 240.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.black45, width: 1),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [kPrimaryDark.withOpacity(0.8), kPrimaryLight.withOpacity(0.5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    // Play Button
                    Container(
                      width: 56.w,
                      height: 56.w,
                      decoration: BoxDecoration(color: kPrimaryLight.withOpacity(0.9), shape: BoxShape.circle),
                      child: Icon(Icons.play_arrow, color: Colors.white, size: 28.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Time Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(text: '00:00', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.white70),
                  AppText(text: '00:30', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.white70),
                ],
              ),

              SizedBox(height: 8.h),

              // Progress Bar
              Container(
                height: 4.h,
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2.r)),
                child: FractionallySizedBox(
                  widthFactor: 0.35,
                  child: Container(
                    decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(2.r)),
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              // Audio Controls Section
              AppText(
                text: 'Audio Controls',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 16.h),

              // Mute Audio Toggle
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.volume_off_rounded, color: kWhite, size: 20.sp),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: 'Mute Audio',
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              textAlign: TextAlign.left,
                            ),
                            AppText(
                              text: 'Audio is playing normally',
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.white54,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isMuted = !isMuted;
                        });
                      },
                      child: Container(
                        width: 44.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: isMuted ? kPrimaryLight : Colors.white24,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Align(
                          alignment: isMuted ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            width: 20.w,
                            height: 20.w,
                            margin: EdgeInsets.symmetric(horizontal: 2.w),
                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // Volume Control
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.volume_up_rounded, color: kWhite, size: 20.sp),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(text: 'Volume', fontSize: 12, fontWeight: FontWeight.w500),
                            AppText(
                              text: 'Adjust audio level',
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.white54,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 4.h,
                              thumbColor: kWhite,
                              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
                              activeTrackColor: kWhite,
                              inactiveTrackColor: Colors.white24,
                            ),
                            child: Slider(
                              value: volumeLevel,
                              min: 0,
                              max: 100,
                              onChanged: (value) {
                                setState(() {
                                  volumeLevel = value;
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        AppText(text: '100%', fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // Audio Status
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8.r)),
                child: Row(
                  children: [
                    Icon(Icons.headphones, color: kWhite, size: 20.sp),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(text: 'Audio Status', fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                          SizedBox(height: 4.h),
                          AppText(
                            text: 'Full audio volume maintained',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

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
                      Icon(Icons.volume_up_outlined, color: Colors.white, size: 20.sp),
                      SizedBox(width: 8.w),
                      AppText(
                        text: 'Apply Volume 100%',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              // Perfect Audio Control Section
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(text: 'Sponsored', fontSize: 10),
                        AppText(
                          text: 'Perfect Audio Control',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 4.h),
                        AppText(
                          text: 'Mute, adjust, and enhance your audio',
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Colors.white54,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: kPrimaryLight.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: AppText(text: 'Upgrade', fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
