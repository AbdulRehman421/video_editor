// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/music/music_screen.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  int selectedFilterIndex = 2; // Cool filter selected by default

  final List<FilterItem> filters = [
    FilterItem('Original', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
    FilterItem('Warm', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
    FilterItem('Cool', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
    FilterItem('Vintage', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
    FilterItem('Gray', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                PopButton(),
                  SizedBox(width: 12.w),
                  AppText(text: 'Filters', fontSize: 20, fontWeight: FontWeight.w600),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      navPush(context, MusicScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(20.r)),
                      child: AppText(text: 'Apply', fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // Main Image Preview
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                width: double.infinity,
                height: 280.h,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), color: Colors.white),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Cool filter overlay
                    if (selectedFilterIndex == 2)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: Colors.blue.withOpacity(0.15),
                        ),
                      ),
                    // Warm filter overlay
                    if (selectedFilterIndex == 1)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: Colors.orange.withOpacity(0.15),
                        ),
                      ),
                    // Vintage filter overlay
                    if (selectedFilterIndex == 3)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: Colors.brown.withOpacity(0.2),
                        ),
                      ),
                    // Gray filter overlay
                    if (selectedFilterIndex == 4)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: Colors.black.withOpacity(0.05),
                        ),
                      ),
                    // Draft Label
                    Positioned(
                      top: 12.h,
                      left: 12.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F1333),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: AppText(text: 'Draft', fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Choose Filter Section
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Choose Filter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 16.h),

                    // Filter Options
                    SizedBox(
                      height: 120.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: filters.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: 12.w),
                            child: _buildFilterOption(filters[index].name, filters[index].imageUrl, index),
                          );
                        },
                      ),
                    ),

                    const Spacer(),

                    // Reset Filters Button
                    Center(
                      child: Container(
                        margin: EdgeInsets.only(bottom: 24.h),
                        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.refresh_rounded, color: Colors.white, size: 20.sp),
                            SizedBox(width: 8.w),
                            AppText(text: 'Reset Filters', fontSize: 14, fontWeight: FontWeight.w500),
                            SizedBox(width: 4.w),
                            AppText(text: '🎨', fontSize: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterOption(String label, String imageUrl, int index) {
    final bool isSelected = selectedFilterIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilterIndex = index;
        });
      },
      child: Column(
        children: [
          Container(
            width: 70.w,
            height: 85.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: isSelected
                  ? Border.all(color: kPrimaryLight, width: 3)
                  : Border.all(color: Colors.transparent, width: 3),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.network(imageUrl, width: double.infinity, height: double.infinity, fit: BoxFit.cover),
                ),
                // Filter overlays
                if (index == 1) // Warm
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.orange.withOpacity(0.15),
                    ),
                  ),
                if (index == 2) // Cool
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.blue.withOpacity(0.15),
                    ),
                  ),
                if (index == 3) // Vintage
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.brown.withOpacity(0.2),
                    ),
                  ),
                if (index == 4) // Gray
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.black.withOpacity(0.05),
                    ),
                  ),
                // Selection indicator
                if (isSelected)
                  Positioned(
                    top: 4.h,
                    right: 4.w,
                    child: Container(
                      width: 18.w,
                      height: 18.h,
                      decoration: BoxDecoration(color: kPrimaryLight, shape: BoxShape.circle),
                      child: Icon(Icons.check, color: Colors.white, size: 12.sp),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          AppText(text: label, fontSize: 12, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400),
        ],
      ),
    );
  }
}

class FilterItem {
  final String name;
  final String imageUrl;

  FilterItem(this.name, this.imageUrl);
}
