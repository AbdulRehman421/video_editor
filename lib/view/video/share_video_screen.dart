// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/tool_button.dart';

class ShareVideoScreen extends StatefulWidget {
  const ShareVideoScreen({super.key});

  @override
  State<ShareVideoScreen> createState() => _ShareVideoScreenState();
}

class _ShareVideoScreenState extends State<ShareVideoScreen> {
  double _currentPosition = 0.0;
  final double _totalDuration = 100.0;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [kPrimaryDark, const Color(0xFF7C3AED), kPrimaryDark],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // App Bar
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      PopButton(),
                        AppText(text: 'Share Video', fontSize: 18, fontWeight: FontWeight.w600),
                        Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(Icons.settings_outlined, color: Colors.white, size: 20.sp),
                        ),
                      ],
                    ),
                  ),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 20.h),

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
                                        color: const Color(0xFF22C55E),
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 8.w,
                                            height: 8.w,
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          SizedBox(width: 6.w),
                                          AppText(text: 'Ready to share', fontSize: 11, fontWeight: FontWeight.w600),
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
                                          BoxShadow(
                                            color: kPrimaryLight.withOpacity(0.5),
                                            blurRadius: 20,
                                            spreadRadius: 5,
                                          ),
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

                          SizedBox(height: 24.h),

                          // Aspect Ratio
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: 'Aspect Ratio',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  textAlign: TextAlign.left,
                                ),
                                SizedBox(height: 12.h),
                                Row(
                                  children: [
                                    _buildAspectRatioButton('Landscape', '16:9', false),
                                    SizedBox(width: 12.w),
                                    _buildAspectRatioButton('Portrait', '1:1', false),
                                    SizedBox(width: 12.w),
                                    _buildAspectRatioButton('Portrait', '9:16', true),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 24.h),

                          // Export Options
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: 'Export Options',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  textAlign: TextAlign.left,
                                ),
                                SizedBox(height: 12.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildButton('Save to Device', kPrimaryLight, Icons.download_rounded),
                                    ),
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: _buildButton('Share', const Color(0xFF10B981), Icons.share_rounded),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 24.h),

                          // Quick Share
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: 'Quick Share',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  textAlign: TextAlign.left,
                                ),
                                SizedBox(height: 12.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    ToolButton(icon: Icons.camera_alt, label: 'Instagram'),
                                    ToolButton(icon: Icons.music_note, label: 'TikTok'),
                                    ToolButton(icon: Icons.play_arrow, label: 'YouTube'),
                                    ToolButton(icon: Icons.chat, label: 'WhatsApp'),
                                    ToolButton(icon: Icons.thumb_up, label: 'Facebook'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 24.h),

                          // Share Without Limits
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        text: 'Share Without Limits',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        textAlign: TextAlign.left,
                                      ),
                                      SizedBox(height: 4.h),
                                      AppText(
                                        text: 'Premium exports with no watermarks',
                                        fontSize: 11,
                                        color: Colors.white70,
                                        textAlign: TextAlign.left,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                  decoration: BoxDecoration(
                                    color: kPrimaryLight,
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: AppText(text: 'Upgrade Now', fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAspectRatioButton(String label, String ratio, bool isSelected) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryLight : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: isSelected ? kPrimaryLight : Colors.white.withOpacity(0.2), width: 1.5),
        ),
        child: Column(
          children: [
            Icon(Icons.crop_portrait, color: Colors.white, size: 24.sp),
            SizedBox(height: 6.h),
            AppText(text: ratio, fontSize: 14, fontWeight: FontWeight.w600),
            SizedBox(height: 2.h),
            AppText(text: label, fontSize: 10, color: Colors.white70),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color color, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12.r)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 18.sp),
          SizedBox(width: 8.w),
          AppText(text: text, fontSize: 13, fontWeight: FontWeight.w600),
        ],
      ),
    );
  }

  Widget _buildSocialButton(String name, Color color, IconData icon) {
    return Column(
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12.r)),
          child: Icon(icon, color: Colors.white, size: 24.sp),
        ),
        SizedBox(height: 6.h),
        AppText(text: name, fontSize: 10, color: Colors.white),
      ],
    );
  }
}
