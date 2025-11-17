// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class TransitionsScreen extends StatefulWidget {
  const TransitionsScreen({super.key});

  @override
  State<TransitionsScreen> createState() => _TransitionsScreenState();
}

class _TransitionsScreenState extends State<TransitionsScreen> {
  String _selectedTransition = 'Swipe Left';

  final List<Map<String, dynamic>> _transitions = [
    {'name': 'Fade', 'icon': Icons.animation, 'badge': false},
    {'name': 'Swipe Right', 'icon': Icons.arrow_forward, 'badge': false},
    {'name': 'Swipe Left', 'icon': Icons.arrow_forward, 'badge': true},
    {'name': 'Swipe Up', 'icon': Icons.arrow_upward, 'badge': false},
    {'name': 'Swipe Down', 'icon': Icons.arrow_upward, 'badge': false},
    {'name': 'Zoom In', 'icon': Icons.zoom_in, 'badge': false},
    {'name': 'Zoom Out', 'icon': Icons.zoom_out, 'badge': false},
    {'name': 'Glitch In', 'icon': Icons.auto_awesome, 'badge': true},
    {'name': 'Glitch Out', 'icon': Icons.auto_awesome, 'badge': true},
    {'name': 'Dissolve', 'icon': Icons.blur_on, 'badge': true},
    {'name': 'Rotate', 'icon': Icons.rotate_right, 'badge': false},
    {'name': 'Split', 'icon': Icons.open_in_full, 'badge': false},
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PopButton(),
                  Row(
                    children: [
                      AppText(text: 'Transitions', fontSize: 18, fontWeight: FontWeight.w600),
                      SizedBox(width: 6.w),
                      Icon(Icons.auto_awesome, color: Colors.white, size: 18.sp),
                    ],
                  ),
                  // Apply Button!!
                  ApplyButton(onTap: () {}),
                ],
              ),
            ),

            // Image Preview Area
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              height: 180.h,
              child: Stack(
                children: [
                  // Clip A (Left Image)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    right: 120.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: 8.h,
                            left: 8.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: AppText(text: 'Clip A', fontSize: 11, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Clip B (Right Image)
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    left: 120.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            'https://images.unsplash.com/photo-1495616811223-4d98c6e9c869?w=800',
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: 8.h,
                            left: 8.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: AppText(text: 'Clip B', fontSize: 11, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Center Circle Button
                  Center(
                    child: Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: kPrimaryLight,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: kPrimaryLight.withOpacity(0.4), blurRadius: 12.r, spreadRadius: 2.r),
                        ],
                      ),
                      child: Icon(Icons.play_arrow, color: Colors.white, size: 28.sp),
                    ),
                  ),

                  // Swipe Left Label
                  Positioned(
                    bottom: 8.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: AppText(text: 'Swipe Left', fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // Transitions Grid
            Expanded(
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF6B4BA1),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24.r), topRight: Radius.circular(24.r)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Choose Transition',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: _transitions.length,
                        itemBuilder: (context, index) {
                          final transition = _transitions[index];
                          final isSelected = _selectedTransition == transition['name'];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedTransition = transition['name'];
                              });
                            },
                            child: Stack(
                              children: [
                                Container(
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    color: isSelected ? kPrimaryLight : const Color(0xFF5E3A8F),
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(transition['icon'], color: Colors.white, size: 28.sp),
                                      SizedBox(height: 8.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                                        child: AppText(
                                          text: transition['name'],
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (transition['badge'])
                                  Positioned(
                                    top: 4.h,
                                    right: 4.w,
                                    child: Container(
                                      padding: EdgeInsets.all(4.w),
                                      decoration: BoxDecoration(color: Colors.amber, shape: BoxShape.circle),
                                      child: Icon(Icons.auto_awesome, color: Colors.white, size: 10.sp),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            Container(
              padding: EdgeInsets.all(16.w),
              color: const Color(0xFF6B4BA1),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.auto_awesome, size: 20.sp),
                label: AppText(text: 'Apply Transition', fontSize: 16, fontWeight: FontWeight.w600),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryLight,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  minimumSize: Size(double.infinity, 50.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
