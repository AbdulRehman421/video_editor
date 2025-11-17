// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/record/record_video_settings.dart';
import 'package:permission_handler/permission_handler.dart';

class RecordVideoScreen extends StatefulWidget {
  const RecordVideoScreen({super.key});

  @override
  State<RecordVideoScreen> createState() => _RecordVideoScreenState();
}

class _RecordVideoScreenState extends State<RecordVideoScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  bool _isInitialized = false;
  int _recordingSeconds = 0;
  Timer? _timer;
  String _recordingTime = '00:00';
  int _selectedCameraIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    // Request permissions
    final cameraStatus = await Permission.camera.request();
    final micStatus = await Permission.microphone.request();

    if (cameraStatus.isGranted && micStatus.isGranted) {
      try {
        _cameras = await availableCameras();
        if (_cameras != null && _cameras!.isNotEmpty) {
          await _setupCamera(_selectedCameraIndex);
        }
      } catch (e) {
        print('Error initializing camera: $e');
        _showError('Failed to initialize camera');
      }
    } else {
      _showError('Camera and microphone permissions are required');
    }
  }

  Future<void> _setupCamera(int cameraIndex) async {
    if (_cameras == null || _cameras!.isEmpty) return;

    if (_cameraController != null) {
      await _cameraController!.dispose();
    }

    _cameraController = CameraController(
      _cameras![cameraIndex],
      ResolutionPreset.high,
      enableAudio: true,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      await _cameraController!.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      print('Error setting up camera: $e');
      _showError('Failed to setup camera');
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
    await _setupCamera(_selectedCameraIndex);
  }

  Future<void> _toggleRecording() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    if (_isRecording) {
      await _stopRecording();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    try {
      await _cameraController!.startVideoRecording();
      setState(() {
        _isRecording = true;
        _recordingSeconds = 0;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _recordingSeconds++;
          _recordingTime = _formatTime(_recordingSeconds);
        });
      });
    } catch (e) {
      print('Error starting recording: $e');
      _showError('Failed to start recording');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final video = await _cameraController!.stopVideoRecording();
      _timer?.cancel();

      setState(() {
        _isRecording = false;
        _recordingTime = '00:00';
      });

      // Show success message with video path
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Video saved: ${video.path}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );

      // You can navigate to editor or preview screen here
      // navPush(context, VideoPreviewScreen(videoPath: video.path));
    } catch (e) {
      print('Error stopping recording: $e');
      _showError('Failed to stop recording');
    }
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cameraController?.dispose();
    super.dispose();
  }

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
                    AppText(text: 'Record Video', fontSize: 18, fontWeight: FontWeight.w600),
                    GestureDetector(
                      onTap: () {
                        navPush(context, RecordVideoSettingsScreen());
                      },
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(Icons.settings, color: Colors.white, size: 20.sp),
                      ),
                    ),
                  ],
                ),
              ),

              // Camera Preview
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Container(
                      decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(20.r)),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Camera Preview
                          if (_isInitialized && _cameraController != null)
                            CameraPreview(_cameraController!)
                          else
                            Container(
                              color: Colors.black12,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(kPinkAccent)),
                                    SizedBox(height: 16.h),
                                    AppText(text: 'Initializing Camera...', fontSize: 14, color: Colors.white70),
                                  ],
                                ),
                              ),
                            ),

                          // Recording Indicator
                          if (_isRecording)
                            Positioned(
                              top: 16.h,
                              left: 16.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20.r)),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 8.w,
                                      height: 8.w,
                                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                    ),
                                    SizedBox(width: 6.w),
                                    AppText(text: 'REC', fontSize: 12, fontWeight: FontWeight.bold),
                                  ],
                                ),
                              ),
                            ),

                          // Switch Camera Button
                          if (_isInitialized && _cameras != null && _cameras!.length > 1)
                            Positioned(
                              top: 16.h,
                              right: 16.w,
                              child: GestureDetector(
                                onTap: _switchCamera,
                                child: Container(
                                  width: 45.w,
                                  height: 45.w,
                                  decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                                  child: Icon(Icons.flip_camera_ios, color: Colors.white, size: 24.sp),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              // Bottom Controls
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  children: [
                    // Action Buttons Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionButton(icon: Icons.photo_library, label: 'Photos', color: const Color(0xFFE91E63)),
                        _buildActionButton(icon: Icons.brush, label: 'Beauty', color: const Color(0xFFFF6B9D)),
                        _buildActionButton(icon: Icons.auto_awesome, label: 'Glitch', color: const Color(0xFF9C27B0)),
                        _buildActionButton(icon: Icons.timer, label: 'Timer', color: const Color(0xFFFFA726)),
                        _buildActionButton(icon: Icons.speed, label: 'Speed', color: const Color(0xFF78909C)),
                      ],
                    ),

                    SizedBox(height: 24.h),

                    // Timer Display
                    AppText(
                      text: _recordingTime,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _isRecording ? Colors.red : Colors.white,
                    ),

                    SizedBox(height: 16.h),

                    // Record Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Flash Button
                        GestureDetector(
                          onTap: () async {
                            if (_cameraController != null && _isInitialized) {
                              final currentMode = _cameraController!.value.flashMode;
                              await _cameraController!.setFlashMode(
                                currentMode == FlashMode.off ? FlashMode.torch : FlashMode.off,
                              );
                              setState(() {});
                            }
                          },
                          child: Container(
                            width: 60.w,
                            height: 60.w,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _cameraController?.value.flashMode == FlashMode.torch
                                      ? Icons.flash_on
                                      : Icons.flash_off,
                                  color: Colors.white,
                                  size: 24.sp,
                                ),
                                AppText(text: 'Flash', fontSize: 10),
                              ],
                            ),
                          ),
                        ),

                        // Record Button
                        GestureDetector(
                          onTap: _isInitialized ? _toggleRecording : null,
                          child: Container(
                            width: 80.w,
                            height: 80.w,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                            child: Center(
                              child: Container(
                                width: 65.w,
                                height: 65.w,
                                decoration: BoxDecoration(
                                  color: _isRecording ? const Color(0xFFE53935) : Colors.red,
                                  shape: _isRecording ? BoxShape.rectangle : BoxShape.circle,
                                  borderRadius: _isRecording ? BorderRadius.circular(12.r) : null,
                                ),
                                child: Icon(
                                  _isRecording ? Icons.stop : Icons.circle,
                                  color: Colors.white,
                                  size: _isRecording ? 35.sp : 45.sp,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Gallery Button
                        GestureDetector(
                          onTap: () {
                            // Open gallery
                          },
                          child: Container(
                            width: 60.w,
                            height: 60.w,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.photo, color: Colors.white, size: 24.sp),
                                AppText(text: 'Gallery', fontSize: 10),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Premium Banner
                    GestureDetector(
                      onTap: () {
                        navPush(context, RecordVideoSettingsScreen());
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [kPrimaryLight.withOpacity(0.3), const Color(0xFFE91E63).withOpacity(0.3)],
                          ),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star, color: Colors.white, size: 18.sp),
                            SizedBox(width: 8.w),
                            AppText(text: 'Premium Camera Features', fontSize: 14, fontWeight: FontWeight.w500),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, required Color color}) {
    return Column(
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12.r)),
          child: Icon(icon, color: Colors.white, size: 24.sp),
        ),
        SizedBox(height: 4.h),
        AppText(text: label, fontSize: 11),
      ],
    );
  }
}
