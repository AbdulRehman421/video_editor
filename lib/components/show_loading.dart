import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class ShowLoading extends StatelessWidget {
  const ShowLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading',
      child: Center(
        child: SizedBox(
          height: 24.h,
          width: 24.h,
          child: const CircularProgressIndicator(color: kPrimaryLight, strokeWidth: 2),
        ),
      ),
    );
  }
}
