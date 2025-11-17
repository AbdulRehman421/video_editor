import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class EffectsScreen extends StatelessWidget {
  const EffectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D1B4E),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3D2B5E),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18.sp),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  AppText(text: 'Glitch Effects ⚡', fontSize: 20, fontWeight: FontWeight.w600),
                  const Spacer(),
                  ApplyButton(
                    onTap: () {
                      // Handle apply action
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Main Image Preview with Effects Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 240.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1492691527719-9d1e07e534b4?w=800'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 12.h,
                          left: 12.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1F1333),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: AppText(text: 'Wave Distortion', fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Effect Thumbnails Row
                  SizedBox(
                    height: 60.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildSmallEffectItem('Original', Colors.grey.shade800, true),
                        SizedBox(width: 8.w),
                        _buildSmallEffectItem('RGB Split', const Color(0xFF8B5CF6)),
                        SizedBox(width: 8.w),
                        _buildSmallEffectItem('Static Noise', const Color(0xFF6366F1)),
                        SizedBox(width: 8.w),
                        _buildSmallEffectItem('Wave', const Color(0xFF60A5FA)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // All Effects Section
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(text: 'All Effects', fontSize: 16, fontWeight: FontWeight.w600, textAlign: TextAlign.left),
                    SizedBox(height: 16.h),

                    // Grid of Effects
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 0.85,
                        children: [
                          _buildEffectCard(
                            'RGB Split',
                            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=400',
                            const Color(0xFFEC4899),
                          ),
                          _buildEffectCard(
                            'Static Noise',
                            'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=400',
                            const Color(0xFF6366F1),
                          ),
                          _buildEffectCard(
                            'Wave Distortion',
                            'https://images.unsplash.com/photo-1634017839464-5c339ebe3cb4?w=400',
                            const Color(0xFF60A5FA),
                          ),
                          _buildEffectCard(
                            'Neon Glow',
                            'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=400',
                            const Color(0xFFEF4444),
                          ),
                          _buildEffectCard(
                            'Pixel Sort',
                            'https://images.unsplash.com/photo-1557672172-298e090bd0f1?w=400',
                            const Color(0xFF8B5CF6),
                          ),
                          _buildEffectCard(
                            'VHS Effect',
                            'https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=400',
                            const Color(0xFF6366F1),
                          ),
                          _buildEffectCard(
                            'Scan Lines',
                            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
                            const Color(0xFF1F2937),
                          ),
                          _buildEffectCard(
                            'Digital Decay',
                            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=400',
                            const Color(0xFFA855F7),
                          ),
                          _buildEffectCard(
                            'Chromatic',
                            'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=400',
                            const Color(0xFFEC4899),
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
    );
  }

  Widget _buildSmallEffectItem(String label, Color color, [bool isSelected = false]) {
    return Container(
      width: 80.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.r),
        border: isSelected ? Border.all(color: kPrimaryLight, width: 2) : null,
      ),
      child: Center(
        child: AppText(text: label, fontSize: 10, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildEffectCard(String title, String imageUrl, Color overlayColor) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: const Color(0xFF3D2B5E)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(12.r), topRight: Radius.circular(12.r)),
                image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(12.r), topRight: Radius.circular(12.r)),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [overlayColor.withOpacity(0.3), overlayColor.withOpacity(0.6)],
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: AppText(text: title, fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
