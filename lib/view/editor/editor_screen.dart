// lib/view/editor/editing_video_screen.dart
// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/controllers/video_editing_provider.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/changes_applied_screen.dart';
import 'package:glitch_video_editor/view/editor/export_video_screen.dart';
import 'package:glitch_video_editor/view/editor/widgets/video_preview_widget.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/tool_button.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:provider/provider.dart';

class EditingVideoScreen extends StatefulWidget {
  final List<File> selectedFiles;
  final List<AssetEntity> selectedVideos;

  const EditingVideoScreen({super.key, required this.selectedFiles, required this.selectedVideos});

  @override
  State<EditingVideoScreen> createState() => _EditingVideoScreenState();
}

class _EditingVideoScreenState extends State<EditingVideoScreen> {
  bool isCreativeToolsSelected = true;

  @override
  void initState() {
    super.initState();
    // Initialize the first video if available
    if (widget.selectedVideos.isNotEmpty) {
      Provider.of<VideoEditingProvider>(context, listen: false).initializeVideo(widget.selectedVideos.first);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VideoEditingProvider(),
      child: Consumer<VideoEditingProvider>(
        builder: (context, controller, child) {
          return Scaffold(
            backgroundColor: kPrimaryLight.withOpacity(0.4),
            appBar: AppBar(
              backgroundColor: kPrimaryLight.withOpacity(0.1),
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20.sp),
                onPressed: () => Navigator.pop(context),
              ),
              title: AppText(text: 'Editing Video', fontSize: 18, fontWeight: FontWeight.w600),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: Icon(Icons.save, color: Colors.white, size: 24.sp),
                  onPressed: () async {
                    if (widget.selectedVideos.isNotEmpty) {
                      final videoFile = await widget.selectedVideos.first.file;
                      final thumbnailPath = await controller.getThumbnailPath(widget.selectedVideos.first);
                      if (videoFile != null && thumbnailPath != null) {
                        navPush(context, ExportVideoScreen(videoPath: videoFile.path, thumbnailPath: thumbnailPath));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: AppText(text: 'Failed to load video or thumbnail.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
            body: Column(
              children: [
                // Video Preview
                videoPreview(context, controller),
                // Play Button
                playButton(context, controller),
                // Timeline
                timeline(context, controller),
                SizedBox(height: 10.h),
                // Tools Tabs
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isCreativeToolsSelected = true;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            decoration: BoxDecoration(
                              color: isCreativeToolsSelected
                                  ? kPrimaryLight.withOpacity(0.3)
                                  : kPrimaryLight.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                            child: AppText(text: 'Creative Tools'),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isCreativeToolsSelected = false;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            decoration: BoxDecoration(
                              color: !isCreativeToolsSelected
                                  ? kPrimaryLight.withOpacity(0.3)
                                  : kPrimaryLight.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                            child: AppText(text: 'Video Tools'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                // Tool Buttons Grid
                Expanded(
                  child: GridView.count(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    crossAxisCount: 3,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 1.3,
                    children: isCreativeToolsSelected
                        ? [
                            ToolButton(onTap: () {}, icon: Icons.flash_on, label: 'Glitch'),
                            ToolButton(onTap: () {}, icon: Icons.filter_vintage_outlined, label: 'Filters'),
                            ToolButton(onTap: () {}, icon: Icons.music_note_outlined, label: 'Music'),
                            ToolButton(onTap: () {}, icon: Icons.emoji_emotions_outlined, label: 'Stickers'),
                            ToolButton(onTap: () {}, icon: Icons.text_fields, label: 'Text'),
                            ToolButton(onTap: () {}, icon: Icons.animation_outlined, label: 'Transitions'),
                          ]
                        : [
                            ToolButton(onTap: () {}, icon: Icons.add_circle_outline, label: 'Join Video'),
                            ToolButton(onTap: () {}, icon: Icons.content_cut, label: 'Cut'),
                            ToolButton(onTap: () {}, icon: Icons.replay, label: 'Reverse'),
                            ToolButton(onTap: () {}, icon: Icons.slow_motion_video, label: 'Slow Motion'),
                            ToolButton(onTap: () {}, icon: Icons.graphic_eq, label: 'Mute'),
                            ToolButton(onTap: () {}, icon: Icons.av_timer, label: 'Fast Motion'),
                            ToolButton(onTap: () {}, icon: Icons.rotate_90_degrees_ccw, label: 'Rotate'),
                            ToolButton(onTap: () {}, icon: Icons.volume_up, label: 'Volume'),
                            ToolButton(onTap: () {}, icon: Icons.gif_box_outlined, label: 'Create GIF'),
                            ToolButton(onTap: () {}, icon: Icons.crop, label: 'Crop'),
                          ],
                  ),
                ),
                // Apply Button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GestureDetector(
                    onTap: () {
                      navPush(context, ChangesAppliedScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        gradient: LinearGradient(colors: [kWhite70, kPinkAccent.withOpacity(0.5)]),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.auto_fix_high, color: Colors.white, size: 20.sp),
                          SizedBox(width: 8.w),
                          AppText(text: 'Apply ✨', fontSize: 16, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                  ),
                ),
                // Bottom Text
                Padding(
                  padding: EdgeInsets.only(bottom: 8.h, top: 4.h),
                  child: AppText(text: 'Ad - Video Editing Tools', fontSize: 10),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    Provider.of<VideoEditingProvider>(context, listen: false).dispose();
    super.dispose();
  }
}
