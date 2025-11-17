// lib/view/editor/export_video_screen.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/appbar_title.dart';
import 'package:glitch_video_editor/components/back_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/editor/widgets/export_video_widgets.dart';

class ExportVideoScreen extends StatefulWidget {
  final String videoPath;
  final String thumbnailPath;

  const ExportVideoScreen({super.key, required this.videoPath, required this.thumbnailPath});

  @override
  State<ExportVideoScreen> createState() => _ExportVideoScreenState();
}

class _ExportVideoScreenState extends State<ExportVideoScreen> with SingleTickerProviderStateMixin {
  double _exportProgress = 0.0;
  bool _isExporting = true;
  bool _exportComplete = false;
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    _startExportSimulation();
  }

  void _startExportSimulation() {
    // Simulate export progress
    Future.delayed(const Duration(milliseconds: 500), () {
      _animationController.forward();
    });

    // Simulate completion after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isExporting = false;
        _exportComplete = true;
        _exportProgress = 100.0;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        elevation: 0,
        leading: Padding(padding: const EdgeInsets.all(8.0), child: PopButton()),
        title: AppbarTitle(title: 'Export Video'),
        centerTitle: true,
      ),
      backgroundColor: kPrimaryDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                // Video Preview
                buildVideoPreview(widget.thumbnailPath, _isExporting),
                SizedBox(height: 24.h),
                // Export Progress
                buildExportProgress(_isExporting, _progressAnimation),
                SizedBox(height: 24.h),
                // Share Buttons (only show when export complete)
                if (_exportComplete) buildShareButtons(_shareToPlatform),
                SizedBox(height: 24.h),
                // Action Buttons
                buildActionButtons(_exportComplete, _saveToGallery, _shareVideo),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _shareToPlatform(String platform) {
    // Implement platform-specific sharing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AppText(text: 'Sharing to $platform...'),
        backgroundColor: kPrimaryLight,
      ),
    );
  }

  void _saveToGallery() {
    // Implement save to gallery functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AppText(text: 'Video saved to gallery!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _shareVideo() {
    // Implement general sharing functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AppText(text: 'Sharing video...'),
        backgroundColor: kPrimaryLight,
      ),
    );
  }
}
