import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/utils/colors.dart';
import 'package:glitch_video_editor/view/premium/premium_screen.dart';

class GetButton extends StatelessWidget {
  const GetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navPush(context, PremiumScreen());
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [kPrimaryDark, kPrimaryLight]),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          child: AppText(text: 'Get', color: kWhite),
        ),
      ),
    );
  }
}
