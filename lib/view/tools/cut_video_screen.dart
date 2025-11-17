// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/components/done_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class CutVideoScreen extends StatefulWidget {
  const CutVideoScreen({super.key});

  @override
  State<CutVideoScreen> createState() => _CutVideoScreenState();
}

class _CutVideoScreenState extends State<CutVideoScreen> {
  double _startTime = 0.0;
  double _endTime = 180.0;
  final double _totalDuration = 180.0; // 3 minutes
  bool _keepAudio = false;

  String _formatDuration(double seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toInt().toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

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
                 AppbarTitle(title: 'Cut Video'),
                  DoneButton(
                    onTap: () {},
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Video Preview
                    Container(
                      height: 280.h,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), color: Colors.black),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
                              fit: BoxFit.cover,
                            ),
                            // Play Button
                            Center(
                              child: Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(
                                  color: kPrimaryLight,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: kPrimaryLight.withOpacity(0.4),
                                      blurRadius: 20.r,
                                      spreadRadius: 4.r,
                                    ),
                                  ],
                                ),
                                child: Icon(Icons.play_arrow, color: Colors.white, size: 36.sp),
                              ),
                            ),
                            // Active Selection Badge
                            Positioned(
                              top: 12.h,
                              left: 12.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  color: kPrimaryLight,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: AppText(text: 'Active Selection', fontSize: 11, fontWeight: FontWeight.w600),
                              ),
                            ),
                            // Duration Badge
                            Positioned(
                              top: 12.h,
                              right: 12.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: AppText(text: '06:00', fontSize: 11, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Timeline Section
                    AppText(text: 'Timeline', fontSize: 16, fontWeight: FontWeight.w600, textAlign: TextAlign.left),

                    SizedBox(height: 12.h),

                    // Timeline Scrubber
                    Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B6BB8).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Stack(
                        children: [
                          // Selected portion
                          Positioned.fill(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: CustomPaint(
                                painter: _TimelineRangePainter(
                                  startPercent: _startTime / _totalDuration,
                                  endPercent: _endTime / _totalDuration,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 8.h),

                    // Time Labels
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(text: '0:00', fontSize: 11, color: Colors.white70),
                          AppText(text: '03:00', fontSize: 11, color: Colors.white70),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Start Time Slider
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B4BA1).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(text: 'Start', fontSize: 13, fontWeight: FontWeight.w500),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: kPrimaryDark,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: AppText(
                                  text: _formatDuration(_startTime),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 4.h,
                              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
                              overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: kPrimaryDark,
                              thumbColor: Colors.white,
                              overlayColor: Colors.white.withOpacity(0.2),
                            ),
                            child: Slider(
                              value: _startTime,
                              min: 0,
                              max: _endTime - 1,
                              onChanged: (value) {
                                setState(() {
                                  _startTime = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // End Time Slider
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B4BA1).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(text: 'End', fontSize: 13, fontWeight: FontWeight.w500),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: kPrimaryDark,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: AppText(
                                  text: _formatDuration(_endTime),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 4.h,
                              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
                              overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: kPrimaryDark,
                              thumbColor: Colors.white,
                              overlayColor: Colors.white.withOpacity(0.2),
                            ),
                            child: Slider(
                              value: _endTime,
                              min: _startTime + 1,
                              max: _totalDuration,
                              onChanged: (value) {
                                setState(() {
                                  _endTime = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Selected Time Display
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B4BA1).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.content_cut, color: Colors.white, size: 20.sp),
                              SizedBox(width: 10.w),
                              AppText(
                                text: 'Selected: ${_formatDuration(_startTime)} - ${_formatDuration(_endTime)}',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                            decoration: BoxDecoration(color: kPrimaryDark, borderRadius: BorderRadius.circular(6.r)),
                            child: AppText(
                              text: _formatDuration(_endTime - _startTime),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Reset Button
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B4BA1).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.refresh, color: kPrimaryLight, size: 20.sp),
                          SizedBox(width: 10.w),
                          AppText(text: 'Reset', fontSize: 14, fontWeight: FontWeight.w500, color: kPrimaryLight),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Keep Audio Toggle
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B4BA1).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.volume_up, color: Colors.white, size: 22.sp),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: AppText(
                              text: 'Keep Audio',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Switch(
                            value: _keepAudio,
                            onChanged: (value) {
                              setState(() {
                                _keepAudio = value;
                              });
                            },
                            activeThumbColor: kPrimaryLight,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: Colors.white24,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Save Cut Button
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.content_cut, size: 22.sp),
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppText(text: 'Save Cut', fontSize: 16, fontWeight: FontWeight.w600),
                          SizedBox(width: 4.w),
                          AppText(text: '✂️', fontSize: 16),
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

                    // Pro Editing Suite Banner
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
                                  text: 'Pro Editing Suite',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  textAlign: TextAlign.left,
                                ),
                                SizedBox(height: 2.h),
                                AppText(
                                  text: 'Precision cutting with frame accuracy',
                                  fontSize: 11,
                                  color: Colors.white70,
                                  textAlign: TextAlign.left,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                            decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(20.r)),
                            child: AppText(text: 'Upgrade', fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineRangePainter extends CustomPainter {
  final double startPercent;
  final double endPercent;

  _TimelineRangePainter({required this.startPercent, required this.endPercent});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kPrimaryLight
      ..style = PaintingStyle.fill;

    final startX = size.width * startPercent;
    final endX = size.width * endPercent;

    final rect = RRect.fromRectAndRadius(Rect.fromLTRB(startX, 0, endX, size.height), Radius.circular(8.r));

    canvas.drawRRect(rect, paint);

    // Draw handles
    final handlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(startX, size.height / 2), 6.r, handlePaint);
    canvas.drawCircle(Offset(endX, size.height / 2), 6.r, handlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
