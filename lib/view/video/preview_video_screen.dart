// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/effects/effects_screen.dart';
import 'package:glitch_video_editor/view/effects/filters_screen.dart';
import 'package:glitch_video_editor/view/music/music_screen.dart';
import 'package:glitch_video_editor/view/sticker/sticker_screen.dart';
import 'package:glitch_video_editor/view/text/text_screen.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/tool_button.dart';
import 'package:glitch_video_editor/view/transition/transition_screen.dart';
import 'package:glitch_video_editor/view/video/share_video_screen.dart';

class PreviewVideoScreen extends StatefulWidget {
  const PreviewVideoScreen({super.key});

  @override
  State<PreviewVideoScreen> createState() => _PreviewVideoScreenState();
}

class _PreviewVideoScreenState extends State<PreviewVideoScreen> {
  double _currentPosition = 0.0;
  final double _totalDuration = 100.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryDark, kPrimaryLight],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PopButton(),
                    AppText(text: 'Preview Video', fontSize: 18, fontWeight: FontWeight.w600),
                    GestureDetector(
                      onTap: () {
                        navPush(context, ShareVideoScreen());
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: kPrimaryLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: AppText(text: 'Confirm', fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // Video Preview Container
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  height: 300.h,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: Colors.black),
                  child: Stack(
                    children: [
                      // Video Placeholder
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Container(
                          color: Colors.grey[800],
                          child: Center(
                            child: Icon(Icons.person, size: 100.sp, color: Colors.white.withOpacity(0.3)),
                          ),
                        ),
                      ),

                      // Recording Badge
                      Positioned(
                        top: 16.h,
                        left: 16.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF4444),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                              ),
                              SizedBox(width: 6.w),
                              AppText(text: 'RECORDED', fontSize: 11, fontWeight: FontWeight.w600),
                            ],
                          ),
                        ),
                      ),

                      // Time Badge
                      Positioned(
                        top: 16.h,
                        right: 16.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Color(0xff2d1b4ef2),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.access_time, color: Color(0xFFF0ABFC), size: 14.sp),
                              SizedBox(width: 4.w),
                              AppText(
                                text: '00:00 / 00:15',
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFFF0ABFC),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Play Button
                      Center(
                        child: Container(
                          width: 80.w,
                          height: 80.w,
                          decoration: BoxDecoration(
                            color: kPrimaryLight,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: kPrimaryLight.withOpacity(0.5), blurRadius: 20, spreadRadius: 5),
                            ],
                          ),
                          child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 50.sp),
                        ),
                      ),

                      // Video Progress Bar
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                            ),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20.r),
                              bottomRight: Radius.circular(20.r),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.play_arrow, color: kPrimaryLight, size: 24.sp),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: SliderTheme(
                                  data: SliderThemeData(
                                    trackHeight: 4.h,
                                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
                                    overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
                                  ),
                                  child: Slider(
                                    value: _currentPosition,
                                    max: _totalDuration,
                                    activeColor: kPrimaryLight,
                                    inactiveColor: Colors.white.withOpacity(0.3),
                                    onChanged: (value) {
                                      setState(() {
                                        _currentPosition = value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                              AppText(text: '00:15', fontSize: 12),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              // Quick Tools Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: 'Quick Tools', fontWeight: FontWeight.w600, textAlign: TextAlign.left),
                    SizedBox(height: 12.h),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 10,
                        children: [
                          ToolButton(onTap: () {}, icon: Icons.crop, label: 'Trim'),
                          ToolButton(
                            onTap: () {
                              navPush(context, const TransitionsScreen());
                            },
                            icon: Icons.rotate_90_degrees_ccw,
                            label: 'Reverse',
                          ),
                          ToolButton(
                            onTap: () {
                              navPush(context, const EffectsScreen());
                            },
                            icon: Icons.electric_bolt_outlined,
                            label: 'Glitch',
                          ),
                          ToolButton(
                            onTap: () {
                              navPush(context, const FiltersScreen());
                            },
                            icon: Icons.filter,
                            label: 'Filters',
                          ),
                          ToolButton(
                            onTap: () {
                              navPush(context, const StickersScreen());
                            },
                            icon: Icons.emoji_emotions,
                            label: 'Stickers',
                          ),
                          ToolButton(
                            onTap: () {
                              navPush(context, const MusicScreen());
                            },
                            icon: Icons.music_note,
                            label: 'Music',
                          ),
                          ToolButton(
                            onTap: () {
                              navPush(context, const AddTextScreen());
                            },
                            icon: Icons.text_fields,
                            label: 'Text',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              // Edit Video Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFE879F9), Color(0xFFF472B6)]),
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFF472B6).withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(16.r),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.edit, color: Colors.white, size: 20.sp),
                            SizedBox(width: 8.w),
                            AppText(text: 'Edit Video ✨', fontSize: 16, fontWeight: FontWeight.bold),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              // Pro Video Editor Banner
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(text: 'Sponsored', fontSize: 10, color: kWhite70),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: 'Pro Video Editor',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.left,
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 3.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE879F9),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: AppText(text: 'Upgrade', fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      AppText(
                        text: 'Unlock all features and remove watermark',
                        fontSize: 11,
                        color: Colors.white70,
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
