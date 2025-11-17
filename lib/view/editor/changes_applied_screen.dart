// ================== Changes Applied Screen ==================
// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/unlock_premium_screen.dart';

class ChangesAppliedScreen extends StatelessWidget {
  const ChangesAppliedScreen({super.key});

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
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icon with glow effect
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 80.w,
                              height: 80.h,
                              decoration: BoxDecoration(
                                color: kPrimaryLight.withOpacity(0.5),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(color: kPrimaryLight.withOpacity(0.5), blurRadius: 40, spreadRadius: 10),
                                ],
                              ),
                            ),
                            Center(
                              child: Container(
                                width: 34.w,
                                height: 34.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 3),
                                ),
                                child: Center(child: Icon(Icons.file_download_done, color: kWhite)),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        // Title
                        AppText(
                          text: 'Changes Applied!',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        SizedBox(height: 8.h),
                        // Subtitle
                        AppText(text: 'Your edits have been saved to this project.', textAlign: TextAlign.center),
                        SizedBox(height: 32.h),
                        // Buttons in a Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: buildButton(
                                label: 'Continue Edit',
                                icon: Icons.movie_edit,
                                isPrimary: true,
                                onTap: () {},
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: buildButton(
                                label: 'Export Video',
                                icon: Icons.video_library,
                                isPrimary: false,
                                onTap: () {
                                  navPush(context, UnlockPremiumScreen());
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButton({
    required String label,
    required IconData icon,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isPrimary ? Colors.white.withOpacity(0.9) : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: isPrimary ? null : Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: isPrimary ? kPrimaryDark : Colors.white, size: 18.sp),
                SizedBox(width: 8.w),
                AppText(text: label, fontSize: 12, color: isPrimary ? kPrimaryDark : Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
