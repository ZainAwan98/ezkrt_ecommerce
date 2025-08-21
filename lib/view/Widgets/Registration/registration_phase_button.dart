/*
 * File: registration_phase_button.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/sized_boxes.dart';

class RegistrationPhaseButton extends StatelessWidget {
  final Function() ontap;
  final String title;
  IconData? icon;
  final Color color;
  bool iconVisible;
  Color titleColor;
  Color iconColor;
  RegistrationPhaseButton({
    super.key,
    required this.ontap,
    required this.title,
    this.iconColor = Colors.white,
    this.titleColor = Colors.white,
    required this.color,
    this.iconVisible = false,
    this.icon = Icons.abc,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        alignment: Alignment.center,
        height: 6.h,
        width: 65.w,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(10.h)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconVisible
                ? Icon(
                    icon,
                    // Icons.email,
                    color: iconColor,
                    size: 3.h,
                  )
                : const SizedBox(),
            size2,
            Text(
              title,
              // "Email Address",
              style: TextStyle(
                color: titleColor,
                fontFamily: 'Calibri',
                fontSize:
                    SizerUtil.deviceType == DeviceType.mobile ? 15.sp : 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
