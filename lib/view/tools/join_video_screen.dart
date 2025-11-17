// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/done_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/tools/widgets/audio_toggle.dart';
import 'package:glitch_video_editor/view/tools/widgets/video_card.dart';

class JoinVideosScreen extends StatefulWidget {
  const JoinVideosScreen({super.key});

  @override
  State<JoinVideosScreen> createState() => _JoinVideosScreenState();
}

class _JoinVideosScreenState extends State<JoinVideosScreen> {
  bool _keepOriginalAudio = false;
  bool _addBackgroundMusic = false;

  final List<Map<String, dynamic>> _videos = [
    {
      'title': 'Skate Tricks',
      'duration': '0:18',
      'image': 'https://images.unsplash.com/photo-1547447134-cd3f5c716030?w=400',
      'isSelected': true,
      'isPremium': true,
    },
    {
      'title': 'Concert',
      'duration': '0:43',
      'image': 'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=400',
      'isSelected': true,
      'isPremium': false,
    },
    {
      'title': 'Travel',
      'duration': '0:18',
      'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
      'isSelected': false,
      'isPremium': false,
    },
    {
      'title': 'Cooking',
      'duration': '0:35',
      'image': 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?w=400',
      'isSelected': false,
      'isPremium': false,
    },
    {
      'title': 'Workout',
      'duration': '1:05',
      'image': 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=400',
      'isSelected': false,
      'isPremium': false,
    },
    {
      'title': 'City Life',
      'duration': '0:31',
      'image': 'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?w=400',
      'isSelected': false,
      'isPremium': true,
    },
  ];

  List<Map<String, dynamic>> get _selectedVideos => _videos.where((video) => video['isSelected'] == true).toList();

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
                  AppbarTitle(title: 'Join Videos'),
                  DoneButton(),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Select Videos Section
                      AppText(
                        text: 'Select Videos',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 12.h),

                      // Videos Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10.w,
                          mainAxisSpacing: 10.h,
                          childAspectRatio: 0.75,
                        ),
                        itemCount: _videos.length,
                        itemBuilder: (context, index) {
                          final video = _videos[index];
                          return VideoCard(
                            title: video['title'],
                            duration: video['duration'],
                            image: video['image'],
                            isSelected: video['isSelected'],
                            isPremium: video['isPremium'],
                            onTap: () {
                              setState(() {
                                _videos[index]['isSelected'] = !_videos[index]['isSelected'];
                              });
                            },
                          );
                        },
                      ),

                      SizedBox(height: 24.h),

                      // Timeline Section
                      AppText(
                        text: 'Timeline (${_selectedVideos.length} clips)',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 12.h),

                      // Timeline Preview
                      Container(
                        height: 80.h,
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6B4BA1).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: _selectedVideos.isEmpty
                            ? Center(
                                child: AppText(text: 'No clips selected', fontSize: 12, color: Colors.white54),
                              )
                            : ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _selectedVideos.length,
                                separatorBuilder: (context, index) => SizedBox(width: 8.w),
                                itemBuilder: (context, index) {
                                  final video = _selectedVideos[index];
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: Stack(
                                      children: [
                                        Image.network(video['image'], width: 100.w, height: 56.h, fit: BoxFit.cover),
                                        Positioned(
                                          top: 4.h,
                                          right: 4.w,
                                          child: Container(
                                            width: 16.w,
                                            height: 16.h,
                                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                            child: Center(
                                              child: AppText(
                                                text: '${index + 1}',
                                                fontSize: 10,
                                                color: kPrimaryDark,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),

                      SizedBox(height: 16.h),

                      // Add More Videos Button
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6B4BA1).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add, color: Colors.white, size: 20.sp),
                            SizedBox(width: 6.w),
                            AppText(text: 'Add More Videos', fontSize: 14, fontWeight: FontWeight.w500),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Audio Options
                      AudioToggle(
                        icon: Icons.volume_up,
                        label: 'Keep Original Audio',
                        value: _keepOriginalAudio,
                        onChanged: (value) {
                          setState(() {
                            _keepOriginalAudio = value;
                          });
                        },
                      ),

                      SizedBox(height: 12.h),

                      AudioToggle(
                        icon: Icons.music_note,
                        label: 'Add Background Music',
                        value: _addBackgroundMusic,
                        onChanged: (value) {
                          setState(() {
                            _addBackgroundMusic = value;
                          });
                        },
                      ),

                      SizedBox(height: 20.h),

                      // Merge & Continue Button
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.merge_type, size: 22.sp),
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppText(text: 'Merge & Continue', fontSize: 16, fontWeight: FontWeight.w600),
                            SizedBox(width: 4.w),
                            AppText(text: '🎉', fontSize: 16),
                          ],
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryLight,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          minimumSize: Size(double.infinity, 54.h),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                          elevation: 0,
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Premium Tools Banner
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6B4BA1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: 'Sponsored',
                                    fontSize: 9,
                                    color: Colors.white54,
                                    textAlign: TextAlign.left,
                                  ),
                                  SizedBox(height: 4.h),
                                  AppText(
                                    text: 'Premium Video Tools',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    textAlign: TextAlign.left,
                                  ),
                                  SizedBox(height: 2.h),
                                  AppText(
                                    text: 'Unlock unlimited merging & effects',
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
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: AppText(text: 'Learn More', fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
