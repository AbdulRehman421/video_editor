// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/import_video_screen.dart';

class PremiumUnlockScreen extends StatelessWidget {
  const PremiumUnlockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryDark, kPrimaryDark.withOpacity(0.8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Success Icon
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF10b981), Color(0xFF059669)],
                      ),
                      boxShadow: [
                        BoxShadow(color: Color(0xFF10b981).withOpacity(0.3), blurRadius: 20, spreadRadius: 5),
                      ],
                    ),
                    child: Icon(Icons.check_rounded, color: Colors.white, size: 60.sp),
                  ),

                  SizedBox(height: 40.h),

                  // Title
                  AppText(text: 'Premium Unlocked!', fontSize: 20.sp, fontWeight: FontWeight.w600, letterSpacing: 0.5),

                  SizedBox(height: 10.h),

                  // Description
                  AppText(
                    text: 'Enjoy unlimited editing, full HD export & no ads.',
                    fontSize: 15,
                    // color: Colors.white.withOpacity(0.8),
                  ),

                  SizedBox(height: 40.h),

                  // Start Editing Button
                  Container(
                    width: double.infinity,
                    height: 56.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: kPrimaryLight.withOpacity(0.7),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28.r),
                        onTap: () {
                          navPush(context, ImportVideoScreen());
                        },
                        child: Center(
                          child: AppText(
                            text: 'Start Editing ✨',
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
