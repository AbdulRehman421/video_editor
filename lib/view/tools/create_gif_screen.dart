// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class CreateGifScreen extends StatefulWidget {
  const CreateGifScreen({super.key});

  @override
  State<CreateGifScreen> createState() => _CreateGifScreenState();
}

class _CreateGifScreenState extends State<CreateGifScreen> {
  String selectedResolution = '720p';
  String selectedFrameRate = '30fps';
  double startTime = 0;
  double endTime = 10;
  bool isLoopGif = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryLight.withOpacity(0.4),
      appBar: AppBar(
        backgroundColor: kPrimaryLight.withOpacity(0.4),
        elevation: 0,
        centerTitle: true,
        leading: PopButton(),
        title: AppbarTitle(title: 'Create GIF'),
        actions: [ApplyButton(onTap: () {})],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Video Preview Section
              Container(
                height: 200.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1611339555312-e607c04352fa?w=400&h=300&fit=crop',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: Colors.black26),
                    ),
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

              // Select GIF Segment Header with time info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: 'Select GIF Segment',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    textAlign: TextAlign.left,
                  ),
                  AppText(text: '00:00:10', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.white70),
                ],
              ),

              SizedBox(height: 8.h),

              // Main Progress Bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 0),
                child: SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 5.h,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 9.r, elevation: 0, disabledThumbRadius: 9.r),
                    activeTrackColor: kPrimaryLight,
                    inactiveTrackColor: Colors.white24,
                  ),
                  child: Slider(value: 5, min: 0, max: 10, onChanged: (value) {}),
                ),
              ),

              SizedBox(height: 4.h),

              // Time indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(text: '00:00:00', fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white70),
                  AppText(text: '00:00:10', fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white70),
                ],
              ),

              SizedBox(height: 16.h),

              // GIF Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryLight.withOpacity(0.25),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      side: BorderSide(color: kPrimaryLight, width: 1.5),
                    ),
                  ),
                  icon: Icon(Icons.image, color: kPrimaryLight, size: 18.sp),
                  label: AppText(text: 'GIF', fontSize: 12, fontWeight: FontWeight.w600, color: kPrimaryLight),
                ),
              ),

              SizedBox(height: 16.h),

              // Start and End Time Sliders Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: kPrimaryLight.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(text: 'Start', fontSize: 10, fontWeight: FontWeight.w600, textAlign: TextAlign.left),
                          SizedBox(height: 8.h),
                          SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 4.h,
                              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7.r),
                              activeTrackColor: kWhite,
                              inactiveTrackColor: Colors.white24,
                            ),
                            child: Slider(
                              value: startTime,
                              min: 0,
                              max: 10,
                              onChanged: (value) {
                                setState(() {
                                  startTime = value;
                                });
                              },
                            ),
                          ),
                          SizedBox(height: 4.h),
                          AppText(text: '00:00:00', fontSize: 9, fontWeight: FontWeight.w500, color: Colors.white70),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: kPrimaryLight.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(text: 'End', fontSize: 10, fontWeight: FontWeight.w600, textAlign: TextAlign.left),
                          SizedBox(height: 8.h),
                          SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 4.h,
                              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7.r),
                              activeTrackColor: kPrimaryLight,
                              inactiveTrackColor: Colors.white24,
                            ),
                            child: Slider(
                              value: endTime,
                              min: 0,
                              max: 10,
                              onChanged: (value) {
                                setState(() {
                                  endTime = value;
                                });
                              },
                            ),
                          ),
                          SizedBox(height: 4.h),
                          AppText(text: '00:00:10', fontSize: 9, fontWeight: FontWeight.w500, color: Colors.white70),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Resolution Section
              AppText(
                text: 'Resolution',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 12.h),

              // Resolution Options
              Row(
                children: [
                  Expanded(
                    child: _ResolutionCard(
                      icon: Icons.sd,
                      title: '480p',
                      subtitle: 'SD Quality',
                      isSelected: selectedResolution == '480p',
                      onTap: () {
                        setState(() {
                          selectedResolution = '480p';
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _ResolutionCard(
                      icon: Icons.hd,
                      title: '720p',
                      subtitle: 'HD Quality',
                      isSelected: selectedResolution == '720p',
                      onTap: () {
                        setState(() {
                          selectedResolution = '720p';
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _ResolutionCard(
                      icon: Icons.high_quality,
                      title: '1080p',
                      subtitle: 'Full HD',
                      isSelected: selectedResolution == '1080p',
                      onTap: () {
                        setState(() {
                          selectedResolution = '1080p';
                        });
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Frame Rate Section
              AppText(
                text: 'Frame Rate',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 12.h),

              // Frame Rate Options
              Row(
                children: [
                  Expanded(
                    child: _FrameRateCard(
                      title: '15fps',
                      subtitle: 'Smaller Size',
                      isSelected: selectedFrameRate == '15fps',
                      onTap: () {
                        setState(() {
                          selectedFrameRate = '15fps';
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _FrameRateCard(
                      title: '30fps',
                      subtitle: 'Balanced',
                      isSelected: selectedFrameRate == '30fps',
                      onTap: () {
                        setState(() {
                          selectedFrameRate = '30fps';
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _FrameRateCard(
                      title: '60fps',
                      subtitle: 'Smooth',
                      isSelected: selectedFrameRate == '60fps',
                      onTap: () {
                        setState(() {
                          selectedFrameRate = '60fps';
                        });
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Loop GIF Section
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: kPrimaryLight.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.loop, color: kPrimaryLight, size: 20.sp),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: 'Loop GIF',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              textAlign: TextAlign.left,
                            ),
                            AppText(
                              text: 'GIF will play continuously',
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
                          isLoopGif = !isLoopGif;
                        });
                      },
                      child: Container(
                        width: 44.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: isLoopGif ? kPrimaryLight : Colors.white24,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Align(
                          alignment: isLoopGif ? Alignment.centerRight : Alignment.centerLeft,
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

              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: kPrimaryLight.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.photo, color: kWhite, size: 20.sp),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: 'GIF Output',
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              textAlign: TextAlign.left,
                            ),
                            AppText(
                              text: '150 Frames . 00:00:05 ',
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.white54,
                              textAlign: TextAlign.left,
                            ),
                            AppText(
                              text: 'Create amazing animated GIFs instantly',
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.white54,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: kPrimaryLight.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: AppText(text: 'Pro GIFs', fontSize: 11, fontWeight: FontWeight.w600),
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

class _ResolutionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _ResolutionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryLight.withOpacity(0.2) : Colors.white10,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: isSelected ? kPrimaryLight : Colors.transparent, width: 1.5),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? kPrimaryLight : Colors.white54, size: 24.sp),
            SizedBox(height: 8.h),
            AppText(
              text: title,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? kPrimaryLight : Colors.white,
            ),
            SizedBox(height: 4.h),
            AppText(text: subtitle, fontSize: 9, fontWeight: FontWeight.w400, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}

class _FrameRateCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _FrameRateCard({required this.title, required this.subtitle, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryLight.withOpacity(0.2) : Colors.white10,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: isSelected ? kPrimaryLight : Colors.transparent, width: 1.5),
        ),
        child: Column(
          children: [
            Icon(Icons.videocam, color: isSelected ? kPrimaryLight : Colors.white54, size: 24.sp),
            SizedBox(height: 8.h),
            AppText(
              text: title,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? kPrimaryLight : Colors.white,
            ),
            SizedBox(height: 4.h),
            AppText(text: subtitle, fontSize: 9, fontWeight: FontWeight.w400, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}
