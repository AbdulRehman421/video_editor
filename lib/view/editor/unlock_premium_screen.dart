// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart'; // Import AppText
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/record/record_video_screen.dart';

class UnlockPremiumScreen extends StatelessWidget {
  const UnlockPremiumScreen({super.key});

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
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      text: 'Unlock Premium ⭐',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                // Subtitle
                AppText(text: 'Export in Full HD & remove watermark'),
                SizedBox(height: 40.h),
                // Feature Cards
                featureCard(icon: Icons.auto_fix_high, label: 'Remove Watermark'),
                SizedBox(height: 12.h),

                featureCard(icon: Icons.high_quality, label: 'Export in Full HD'),
                SizedBox(height: 12.h),

                featureCard(icon: Icons.auto_awesome, label: 'Unlock All Glitch Effects'),
                SizedBox(height: 12.h),

                featureCard(icon: Icons.check_circle, label: 'No Ads'),
                SizedBox(height: 32.h),
                // Buttons in a Row
                Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFF472B6), Color(0xFFFB923C)]),
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFF472B6).withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: InkWell(
                    onTap: () {
                      navPush(context, RecordVideoScreen());
                    },
                    borderRadius: BorderRadius.circular(16.r),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 20.sp),
                        SizedBox(width: 8.w),
                        AppText(text: 'Start Free Trial 🚀'),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: AppText(text: 'Maybe Later'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget featureCard({required IconData icon, required String label}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(12.r)),
                child: Icon(icon, color: Colors.white, size: 20.sp),
              ),
              SizedBox(width: 12.w),
              AppText(text: label),
            ],
          ),
        ),
      ),
    );
  }
}
