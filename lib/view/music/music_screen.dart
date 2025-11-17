// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<MusicTrack> tracks = [
    MusicTrack('Neon Vibes 🎸', '2:15', false),
    MusicTrack('Retro Beat', '3:42', true),
    MusicTrack('Cyber Dreams 🎵', '3:20', false),
    MusicTrack('Digital Pulse', '2:58', false),
    MusicTrack('Glitch Wave 🌊', '2:05', false),
    MusicTrack('Synthwave Nights', '4:12', false),
    MusicTrack('Electric Horizon', '3:33', false),
    MusicTrack('Pixel Paradise 🎮', '2:47', false),
    MusicTrack('Tech Noir', '3:55', false),
    MusicTrack('Neon Skyline 🌆', '3:18', false),
    MusicTrack('Future Bass', '2:29', false),
    MusicTrack('Retro Fusion', '3:01', false),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3D2656),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kPrimaryDark, const Color(0xFF4A3268)],
                ),
              ),
              child: Column(
                children: [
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
                        AppText(text: 'Music', fontSize: 20, fontWeight: FontWeight.w600),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                          decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(20.r)),
                          child: AppText(text: 'Apply', fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),

                  // Tab Bar
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1), width: 1)),
                      ),
                      child: TabBar(
                        dividerColor: Colors.transparent,
                        controller: _tabController,
                        indicatorColor: kPrimaryLight,
                        indicatorWeight: 3,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.white.withOpacity(0.6),
                        labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
                        unselectedLabelStyle: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                        ),
                        tabs: const [
                          Tab(text: 'Tracks'),
                          Tab(text: 'Import'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Tracks Tab
                  _buildTracksTab(),

                  // Import Tab
                  _buildImportTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTracksTab() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: _buildTrackItem(tracks[index]),
        );
      },
    );
  }

  Widget _buildTrackItem(MusicTrack track) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(color: const Color(0xFF4A3268), borderRadius: BorderRadius.circular(12.r)),
      child: Row(
        children: [
          // Music Icon
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(color: const Color(0xFF5E3A8F), borderRadius: BorderRadius.circular(10.r)),
            child: Icon(Icons.music_note_rounded, color: kPrimaryLight, size: 24.sp),
          ),

          SizedBox(width: 12.w),

          // Track Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: track.name, fontSize: 14, fontWeight: FontWeight.w500, textAlign: TextAlign.left),
                SizedBox(height: 2.h),
                AppText(
                  text: track.duration,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.6),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),

          // Play/Pause Button
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(8.r)),
            child: Icon(track.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 20.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildImportTab() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Music Icon Container
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(color: const Color(0xFF4A3268), borderRadius: BorderRadius.circular(20.r)),
              child: Icon(Icons.music_note_rounded, color: kPrimaryLight, size: 60.sp),
            ),

            SizedBox(height: 24.h),

            // Import Text
            AppText(
              text: 'Import music from your device',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.9),
            ),

            SizedBox(height: 20.h),

            // Import Button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(25.r)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.upload_rounded, color: Colors.white, size: 20.sp),
                  SizedBox(width: 8.w),
                  AppText(text: 'Import File', fontSize: 14, fontWeight: FontWeight.w600),
                  SizedBox(width: 4.w),
                  AppText(text: '📁', fontSize: 14),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Supported Formats
            AppText(
              text: 'Supported formats: MP3, WAV, M4A, AAC',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.5),
            ),
          ],
        ),
      ),
    );
  }
}

class MusicTrack {
  final String name;
  final String duration;
  final bool isPlaying;

  MusicTrack(this.name, this.duration, this.isPlaying);
}
