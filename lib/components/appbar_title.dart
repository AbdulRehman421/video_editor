import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';

class AppbarTitle extends StatelessWidget {
  const AppbarTitle({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppText(text: title, fontSize: 18.sp);
  }
}
