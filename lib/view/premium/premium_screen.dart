// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/splash/premium_splash.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  bool isYearlySelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryLight, kPrimaryDark],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Top Icon
                  Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: kPurpleMedium.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(Icons.videocam_outlined, color: kWhite, size: 32.sp),
                  ),
                  SizedBox(height: 10.h),

                  // Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(text: 'Unlock Pro Features ', fontSize: 22.sp),
                      Text('⭐', style: TextStyle(fontSize: 22.sp)),
                    ],
                  ),
                  SizedBox(height: 5.h),

                  // Subtitle
                  AppText(text: 'Upgrade to enjoy full access', fontSize: 14, fontWeight: FontWeight.w400),
                  SizedBox(height: 24.h),

                  // Features List
                  featureItem(Icons.block, 'Remove Watermark'),
                  SizedBox(height: 10.h),
                  featureItem(Icons.lock_open, 'Export in Full HD'),
                  SizedBox(height: 10.h),
                  featureItem(Icons.bolt, 'Unlock All Glitch Effects'),
                  SizedBox(height: 10.h),
                  featureItem(Icons.close, 'No Ads'),
                  SizedBox(height: 20.h),

                  // Pricing Plans
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 10.w,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isYearlySelected = false;
                          });
                        },
                        child: Container(
                          height: 150.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                            color: isYearlySelected ? kPrimaryLight.withOpacity(0.3) : kPrimaryDark.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: isYearlySelected ? Colors.transparent : kPinkAccent, width: 2),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(text: 'Monthly Plan', fontSize: 14, fontWeight: FontWeight.w600),
                                SizedBox(height: 8.h),
                                AppText(text: '\$4.99', fontSize: 24, fontWeight: FontWeight.w700),
                                SizedBox(height: 4.h),
                                AppText(text: '/ month', fontSize: 12, fontWeight: FontWeight.w400, color: kWhite70),
                              ],
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isYearlySelected = true;
                          });
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 150.h,
                              width: 150.w,
                              decoration: BoxDecoration(
                                color: isYearlySelected
                                    ? kPrimaryDark.withOpacity(0.2)
                                    : kPrimaryLight.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(
                                  color: isYearlySelected ? kPinkAccent : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AppText(text: 'Yearly Plan', fontSize: 14, fontWeight: FontWeight.w600),
                                    SizedBox(height: 8.h),
                                    AppText(text: '\$24.99', fontSize: 24, fontWeight: FontWeight.w700),
                                    SizedBox(height: 4.h),
                                    AppText(text: '/ year', fontSize: 12, fontWeight: FontWeight.w400, color: kWhite70),
                                    SizedBox(height: 8.h),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                      decoration: BoxDecoration(
                                        color: kPinkAccent.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                      child: AppText(text: 'Save 60%', fontSize: 11, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: -12.h,
                              right: 20.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: kPinkAccent,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: AppText(
                                  text: 'RECOMMENDED',
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // Try Premium Free
                  AppText(text: 'Try Premium Free', fontSize: 14, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),

                  // Start Free Trial Button
                  GestureDetector(
                    onTap: () {
                      navPush(context, PremiumUnlockScreen());
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [kPinkAccent, Color(0xFFFF6B9D)]),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.card_giftcard, color: kWhite, size: 20.sp),
                          SizedBox(width: 8.w),
                          AppText(text: 'Start 3-Day Free Trial ', fontSize: 15, fontWeight: FontWeight.w700),
                          Text('🔥', style: TextStyle(fontSize: 15.sp)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Upgrade Now Button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [kPinkAccent, Color(0xFFFF6B9D)]),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('⭐', style: TextStyle(fontSize: 15.sp)),
                          SizedBox(width: 8.w),
                          AppText(text: 'Upgrade Now', fontSize: 15, fontWeight: FontWeight.w700),
                          SizedBox(width: 8.w),
                          Text('⭐', style: TextStyle(fontSize: 15.sp)),
                        ],
                      ),
                    ),
                  ),

                  // Restore Purchase
                  TextButton(
                    onPressed: () {},
                    child: AppText(
                      text: 'Restore Purchase',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: kWhite70,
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

  Widget featureItem(IconData icon, String text) {
    return Row(
      children: [
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(color: kPurpleMedium.withOpacity(0.8), borderRadius: BorderRadius.circular(10.r)),
          child: Icon(icon, color: kWhite, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: AppText(text: text, fontSize: 15, textAlign: TextAlign.left),
        ),
      ],
    );
  }
}
