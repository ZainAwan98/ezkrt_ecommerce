/*
 * File: ps_button_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class PSButtonWidget extends StatelessWidget {
  final double height;
  final String buttonName;
  final Color textcolor;
  final Color buttonColor;
  final double textSize;
  final Function() ontap;
  const PSButtonWidget({
    super.key,
    this.height = 10,
    required this.buttonName,
    this.textSize = 14,
    required this.textcolor,
    required this.buttonColor,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 7.h,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: buttonColor),
        child: Text(
          buttonName,
          style: TextStyle(
            fontSize: textSize,
            color: textcolor,
            fontFamily: 'Calibri',
          ),
        ),
      ),
    );
  }
}
