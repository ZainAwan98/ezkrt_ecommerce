/*
 * File: blue_rectangle_button.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/sized_boxes.dart';

class BlueRectangleButton extends StatelessWidget {
  final Function() ontap;
  final String title;
  IconData? icon;
  final Color color;
  bool iconVisible;
  Color titleColor;
  Color iconColor;
  bool image;
  BlueRectangleButton({
    super.key,
    required this.ontap,
    required this.title,
    this.iconColor = Colors.white,
    this.titleColor = Colors.white,
    required this.color,
    this.iconVisible = false,
    this.image = false,
    this.icon = Icons.abc,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: padding5,
        child: Container(
          alignment: Alignment.center,
          height: 6.h,
          width: 100.w,
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(5)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: title.length > 9 ? 26.w : 27.w,
              ),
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
                    fontSize: SizerUtil.deviceType == DeviceType.mobile
                        ? 15.sp
                        : 12.sp,
                    fontWeight: FontWeight.bold),
              ),
              image
                  ? SizedBox(
                      width: title.length > 9 ? 12.5.w : 18.w,
                    )
                  : const SizedBox(),
              image
                  ? Padding(
                      padding: EdgeInsets.fromLTRB(0, 0.8.h, 0, 0),
                      child: Image.asset(
                        "assets/icons/loadyourcart.png",
                        height: 3.h,
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
