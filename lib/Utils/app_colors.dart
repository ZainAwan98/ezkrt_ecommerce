import 'package:flutter/material.dart';

class AppColors {
  static Color kwhite = const Color(0xffFFFFFF);
  static Color kblack = const Color.fromARGB(255, 0, 0, 0);
  static Color kyellow = const Color.fromARGB(255, 236, 174, 15);
  static Color kred = const Color(0xffE42320);
  static Color kgreyText = const Color(0x00bbb6b6);
  static Color kblue = const Color.fromRGBO(21, 44, 164, 1);
  static Color kgrey = const Color(0xff545454);
  static Color kgreen = Colors.green;
  static Color korange = Colors.orange;
  static Color korangeCOD = const Color(0xffEE9714);
  static Color klightgrey = const Color(0xffF5F5F5);
  static Color kgrey77 = const Color(0xff777777);
  static Color kEmailButtonBlue = const Color(0xff152CA4);
  static Color kprofileBackgroundColor = const Color(0xffEFF1FB);
  static Color kTransparent = Colors.transparent;
  static Color kgreyButtonColor = const Color(0xffEFF1FB);
  static Color redButton = const Color(0xffDE0606);

  /* -------------------------------------------------------------------------- */
  /*                                  CC AVENUE                                 */
  /* -------------------------------------------------------------------------- */
  static const white = Colors.white;
  static const primary = Color(0xff0c1321);
  static const blueAccent = Colors.blueAccent;
  static Color grey200 = Colors.grey.shade400;
  static var redAccent = Colors.red.shade400;
  static const blackLight = Colors.black;
  static Color grey400 = Colors.grey.shade400;
  static Color kBlueDarkColor = const Color(0xff151c2f);
  static Color kBlueLightColor = const Color(0xff2f3f55);
  static Color kBlackTextColor = Colors.black87;
  static Color greenColor = const Color(0xff1DA012);
  static Color redColor = Colors.red;
  static Color greenDrak = Colors.green;
  static Color lightBlue = const Color(0xff4887E5);
  static Color accentPurpleColor = const Color(0xFF6A53A1);
  static Color couponBlue = const Color(0xFF4887E5);

  static int getColorFromHex(String hexColor) {
    hexColor = hexColor.toLowerCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "0xFF$hexColor";
    } else {
      return 777777;
    }
    return int.parse(hexColor);
  }
}
