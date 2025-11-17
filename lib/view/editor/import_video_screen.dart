// lib/view/editor/import_video_screen.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/show_loading.dart';
import 'package:glitch_video_editor/controllers/import_video_provider.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/editor_screen.dart';
import 'package:glitch_video_editor/view/editor/widgets/import_video_widget.dart';
import 'package:provider/provider.dart';

class ImportVideoScreen extends StatefulWidget {
  const ImportVideoScreen({super.key});

  @override
  State<ImportVideoScreen> createState() => _ImportVideoScreenState();
}

class _ImportVideoScreenState extends State<ImportVideoScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch videos when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VideoProvider>(context, listen: false).fetchVideos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryDark,
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText(text: 'Import Video', fontSize: 18, fontWeight: FontWeight.w600),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white, size: 24.sp),
            onPressed: () {
              // Implement search functionality if needed
            },
          ),
        ],
      ),
      body: Consumer<VideoProvider>(
        builder: (context, videoProvider, child) {
          return Column(
            children: [
              // Tabs
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    buildTab('Gallery', true),
                    SizedBox(width: 12.w),
                    buildTab('Files', false),
                    SizedBox(width: 12.w),
                    buildTab('Cloud', false),
                  ],
                ),
              ),
              // Video Grid
              Expanded(
                child: videoProvider.isLoading
                    ? ShowLoading()
                    : videoProvider.errorMessage != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              text: videoProvider.errorMessage!,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: kWhite,
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () {
                                Provider.of<VideoProvider>(context, listen: false).fetchVideos();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kPrimaryLight,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                              ),
                              child: AppText(text: 'Retry', fontSize: 14, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      )
                    : videoProvider.videos.isEmpty
                    ? Center(
                        child: AppText(
                          text: 'No videos found',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: kWhite,
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8.w,
                            mainAxisSpacing: 8.h,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: videoProvider.videos.length,
                          itemBuilder: (context, index) {
                            return videoThumbnail(context, videoProvider, videoProvider.videos[index], index);
                          },
                        ),
                      ),
              ),
              // Bottom Bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                decoration: BoxDecoration(
                  color: kPrimaryDark,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: Offset(0, -5))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.white.withOpacity(0.3)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        child: AppText(text: 'Cancel', fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: kPrimaryLight),
                            child: Icon(Icons.check, color: Colors.white, size: 14.sp),
                          ),
                          SizedBox(width: 8.w),
                          AppText(
                            text: '${videoProvider.selectedVideos.length} Selected',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: videoProvider.selectedVideos.isEmpty
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditingVideoScreen(
                                      selectedVideos: videoProvider.selectedVideos.toList(),
                                      selectedFiles: [],
                                    ),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryLight.withOpacity(0.8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(text: 'Next', fontSize: 16, fontWeight: FontWeight.w600),
                            SizedBox(width: 4.w),
                            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14.sp),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Advertisement Space
              Container(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: AppText(text: '• Advertisement Space', fontSize: 10, color: Colors.white.withOpacity(0.5)),
              ),
            ],
          );
        },
      ),
    );
  }
}
