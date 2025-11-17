// ignore_for_file: deprecated_member_use, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/tools_screen/tools_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 2;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [kPrimaryLight, kPrimaryDark],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Central image placeholder
                        Container(
                          width: 250.w,
                          height: 250.h,
                          decoration: BoxDecoration(
                            // color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(image: AssetImage('assets/images/intro1.png'), fit: BoxFit.cover),
                          ),
                        ),
                        SizedBox(height: 32),
                        // Title
                        AppText(
                          text: 'Create stunning glitch videos',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: kWhite,
                        ),
                        SizedBox(height: 16.h),
                        // Subtitle
                        AppText(
                          text: 'Easily add filters, glitch videos, music to your videos.',
                          fontSize: 14.sp,
                          color: kWhite,
                        ),
                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [kPrimaryLight, kPrimaryDark],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Central image placeholder
                        Container(
                          width: 250.w,
                          height: 250.h,
                          decoration: BoxDecoration(
                            // color: Colors.white.withOpacity(0.2),
                            image: DecorationImage(image: AssetImage('assets/images/intro2.png')),
                          ),
                        ),
                        SizedBox(height: 32),
                        // Title
                        AppText(
                          text: 'Powerful editing tools',
                          fontSize: 20.sp,
                          color: kWhite,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(height: 16.h),
                        // Subtitle
                        AppText(
                          text: 'Trim, cut, add music, effects, filters, stickers, and more.',
                          fontSize: 16.sp,
                          color: kWhite,
                        ),
                        SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Bottom navigation bar
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Page indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_totalPages, (index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index ? Colors.white : Colors.white.withOpacity(0.5),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 24),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    if (_currentPage > 0)
                      GestureDetector(
                        onTap: () {
                          _pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
                        },
                        child: Container(
                          decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(30)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            child: AppText(text: '< Back'),
                          ),
                        ),
                      ),
                    GestureDetector(
                      onTap: () {
                        if (_currentPage < _totalPages - 1) {
                          _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
                        } else {
                          navPush(context, ToolsScreen());
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), color: kPrimaryLight),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
                          child: AppText(
                            text: _currentPage < _totalPages - 1 ? 'Next >' : 'Get Started ✓',
                            color: kWhite,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
