/*
 * File: logo_and_back_arrow_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class LogoAndBackWidget extends StatelessWidget {
  final bool isBack;
  const LogoAndBackWidget({super.key, this.isBack = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          isBack
              ? InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: Icon(
                      Icons.arrow_back,
                      size: 4.h,
                    ),
                  ),
                )
              : const SizedBox(),
          SizedBox(
            width: 5.w,
          ),
          Image.asset(
            "assets/icons/ezkrt_logo.png",
            height: 7.h,
          )
        ],
      ),
    );
  }
}
