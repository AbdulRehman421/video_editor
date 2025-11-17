import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/record/widgets/drop_down_item.dart';
import 'package:glitch_video_editor/view/splash/switch_item.dart';
import 'package:glitch_video_editor/view/video/preview_video_screen.dart';

class RecordVideoSettingsScreen extends StatefulWidget {
  const RecordVideoSettingsScreen({super.key});

  @override
  State<RecordVideoSettingsScreen> createState() => _RecordVideoSettingsScreenState();
}

class _RecordVideoSettingsScreenState extends State<RecordVideoSettingsScreen> {
  bool microphoneEnabled = true;
  bool gridOverlay = false;
  bool mirrorFrontCamera = true;
  bool stabilization = true;
  bool autoSaveDrafts = true;
  bool hdrRecording = true;

  String resolution = '1080p';
  String frameRate = '30 fps';
  String audioSource = 'Default';
  String saveLocation = 'Internal';
  String bitrate = 'Standard';
  String format = 'MP4';

  // Define dropdown options
  final List<String> resolutionOptions = ['720p', '1080p', '4K'];
  final List<String> frameRateOptions = ['24 fps', '30 fps', '60 fps'];
  final List<String> audioSourceOptions = ['Default', 'External Mic', 'Bluetooth'];
  final List<String> saveLocationOptions = ['Internal', 'SD Card', 'Cloud'];
  final List<String> bitrateOptions = ['Low', 'Standard', 'High'];
  final List<String> formatOptions = ['MP4', 'AVI', 'MOV'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryDark, kPrimaryLight],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PopButton(),
                    AppText(text: 'Settings', fontSize: 18, fontWeight: FontWeight.w600),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(Icons.close, color: Colors.white, size: 20.sp),
                      ),
                    ),
                  ],
                ),
              ),

              // Settings List
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    // Video Quality Section
                    headerSection('Video Quality'),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.high_quality,
                      label: 'Resolution',
                      value: resolution,
                      options: resolutionOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            resolution = newValue;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.speed,
                      label: 'Frame Rate',
                      value: frameRate,
                      options: frameRateOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            frameRate = newValue;
                          });
                        }
                      },
                    ),

                    SizedBox(height: 24.h),

                    // Audio Section
                    headerSection('Audio'),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.mic,
                      label: 'Microphone',
                      value: microphoneEnabled,
                      onChanged: (val) => setState(() => microphoneEnabled = val),
                    ),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.speaker,
                      label: 'Audio Source',
                      value: audioSource,
                      options: audioSourceOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            audioSource = newValue;
                          });
                        }
                      },
                    ),

                    SizedBox(height: 24.h),

                    // Camera Options Section
                    headerSection('Camera Options'),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.grid_on,
                      label: 'Grid Overlay',
                      value: gridOverlay,
                      onChanged: (val) => setState(() => gridOverlay = val),
                    ),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.flip_camera_android,
                      label: 'Mirror Front Camera',
                      value: mirrorFrontCamera,
                      onChanged: (val) => setState(() => mirrorFrontCamera = val),
                    ),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.video_stable,
                      label: 'Stabilization',
                      value: stabilization,
                      onChanged: (val) => setState(() => stabilization = val),
                    ),

                    SizedBox(height: 24.h),

                    // Storage Section
                    headerSection('Storage'),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.folder,
                      label: 'Save Location',
                      value: saveLocation,
                      options: saveLocationOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            saveLocation = newValue;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.save,
                      label: 'Auto Save Drafts',
                      value: autoSaveDrafts,
                      onChanged: (val) => setState(() => autoSaveDrafts = val),
                    ),

                    SizedBox(height: 24.h),

                    // Advanced Section
                    headerSection('Advanced'),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.tune,
                      label: 'Bitrate',
                      value: bitrate,
                      options: bitrateOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            bitrate = newValue;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 12.h),
                    dropdownItem(
                      icon: Icons.video_file,
                      label: 'Format',
                      value: format,
                      options: formatOptions,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            format = newValue;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 12.h),
                    switchItem(
                      icon: Icons.hdr_on,
                      label: 'HDR Recording',
                      value: hdrRecording,
                      onChanged: (val) => setState(() => hdrRecording = val),
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),

              // Save Button
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFE879F9), Color(0xFFF472B6)]),
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFF472B6).withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        navPush(context, PreviewVideoScreen());
                      },
                      borderRadius: BorderRadius.circular(16.r),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle, color: Colors.white, size: 20.sp),
                            SizedBox(width: 8.w),
                            AppText(text: 'Save Settings ✓', fontSize: 16, fontWeight: FontWeight.bold),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget headerSection(String title) {
    return AppText(text: title, fontSize: 14, fontWeight: FontWeight.w600, textAlign: TextAlign.left);
  }
}
