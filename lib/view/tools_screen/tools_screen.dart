// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/import_video_screen.dart';
import 'package:glitch_video_editor/view/effects/filters_screen.dart';
import 'package:glitch_video_editor/view/music/music_screen.dart';
import 'package:glitch_video_editor/view/record/record_video_screen.dart';
import 'package:glitch_video_editor/view/sticker/sticker_screen.dart';
import 'package:glitch_video_editor/view/text/text_screen.dart';
import 'package:glitch_video_editor/view/tools/create_gif_screen.dart' hide kPrimaryLight, kPrimaryDark, AppText;
import 'package:glitch_video_editor/view/tools/cut_video_screen.dart';
import 'package:glitch_video_editor/view/tools/fast_motion_screen.dart';
import 'package:glitch_video_editor/view/tools/join_video_screen.dart';
import 'package:glitch_video_editor/view/tools/mute_video_screen.dart';
import 'package:glitch_video_editor/view/tools/reverse_video_screen.dart';
import 'package:glitch_video_editor/view/tools/slowmo_screen.dart';
import 'package:glitch_video_editor/view/tools/split_video_screen.dart';
import 'package:glitch_video_editor/view/tools/video_to_audio_screen.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/get_button.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/primary_button.dart';
import 'package:glitch_video_editor/view/tools_screen/widgets/tool_button.dart';
import 'package:glitch_video_editor/view/transition/transition_screen.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final creativeTools = [
      {'icon': Icons.auto_awesome, 'label': 'Shapes', 'onTap': () => navPush(context, FastMotionScreen())},
      {'icon': Icons.filter, 'label': 'Filters', 'onTap': () => navPush(context, FiltersScreen())},
      {'icon': Icons.music_note, 'label': 'Music', 'onTap': () => navPush(context, MusicScreen())},
      {'icon': Icons.emoji_emotions_outlined, 'label': 'Stickers', 'onTap': () => navPush(context, StickersScreen())},
      {'icon': Icons.text_fields, 'label': 'Text', 'onTap': () => navPush(context, AddTextScreen())},
      {'icon': Icons.animation, 'label': 'Transition', 'onTap': () => navPush(context, TransitionsScreen())},
    ];

    final videoTools = [
      {'icon': Icons.link, 'label': 'Join Video', 'onTap': () => navPush(context, JoinVideosScreen())},
      {'icon': Icons.cut, 'label': 'Cut', 'onTap': () => navPush(context, CutVideoScreen())},
      {'icon': Icons.loop, 'label': 'Reverse', 'onTap': () => navPush(context, ReverseVideoScreen())},
      {'icon': Icons.call_split, 'label': 'Split', 'onTap': () => navPush(context, SplitVideoScreen())},
      {'icon': Icons.graphic_eq, 'label': 'To Audio', 'onTap': () => navPush(context, VideoToAudioScreen())},
      {'icon': Icons.slow_motion_video, 'label': 'Slowmo', 'onTap': () => navPush(context, SlowMotionScreen())},
      {'icon': Icons.volume_off, 'label': 'Mute', 'onTap': () => navPush(context, MuteVideoScreen())},
      {'icon': Icons.gif_box, 'label': 'GIF', 'onTap': () => navPush(context, CreateGifScreen())},
      {'icon': Icons.rotate_90_degrees_ccw, 'label': 'Rotate', 'onTap': () => navPush(context, JoinVideosScreen())},
      {'icon': Icons.volume_up, 'label': 'Volume', 'onTap': () => navPush(context, JoinVideosScreen())},
      {'icon': Icons.crop, 'label': 'Crop', 'onTap': () => navPush(context, JoinVideosScreen())},
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryLight, kPrimaryDark],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 80.h),
              Container(
                width: double.infinity,
                color: kPrimaryDark.withOpacity(0.6),

                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(text: 'Professional Editing Tools', fontSize: 16, fontWeight: FontWeight.w600),
                    GetButton(),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Header
                    SizedBox(height: 24.h),

                    // Import Buttons
                    Row(
                      children: [
                        Expanded(
                          child: PrimaryButton(
                            onTap: () {
                              navPush(context, ImportVideoScreen());
                            },
                            label: 'Import Video',
                            icon: Icons.video_library,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            onTap: () {
                              navPush(context, RecordVideoScreen());
                            },
                            label: 'Record Video',
                            icon: Icons.videocam_outlined,
                            backgroundColor: kPinkAccent.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),

                    // Creative Tools Section
                    AppText(text: 'Creative Tools', fontSize: 14, fontWeight: FontWeight.w500, color: kWhite),
                    SizedBox(height: 10.h),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.all(0),
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: creativeTools.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final tool = creativeTools[index];
                        return ToolButton(
                          icon: tool['icon'] as IconData,
                          label: tool['label'] as String,
                          onTap: tool['onTap'] as VoidCallback,
                        );
                      },
                    ),

                    SizedBox(height: 30.h),

                    // Video Tools Section
                    AppText(text: 'Video Tools', fontSize: 14, fontWeight: FontWeight.w500, color: kWhite),
                    SizedBox(height: 10.h),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.all(0),
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: videoTools.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final tool = videoTools[index];
                        return ToolButton(
                          icon: tool['icon'] as IconData,
                          label: tool['label'] as String,
                          onTap: tool['onTap'] as VoidCallback,
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                    // Premium Button
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [kPinkAccent, kPrimaryLight]),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: kYellowAccent, size: 20.sp),
                          SizedBox(width: 8.w),
                          AppText(text: 'Upgrade to Premium', fontSize: 16, fontWeight: FontWeight.w700),
                        ],
                      ),
                    ),
                    SizedBox(height: 30.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
