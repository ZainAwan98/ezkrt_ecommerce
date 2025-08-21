import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomNameBar extends StatelessWidget {
  String title;
  CustomNameBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.kprofileBackgroundColor,
      width: 100.w,
      height: 5.h,
      child: Padding(
        padding: EdgeInsets.only(left: 5.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Text(
                title,
                style: sans12bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
