import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';

class ShowSnackBar {
  static showSnackBar(context, String message, {bool error = false}) {
    final snackBar = SnackBar(
      backgroundColor: error == true ? AppColors.kred : AppColors.kblack,
      duration: const Duration(seconds: 3),
      content: Text(
        message,
        style: sans10light.copyWith(color: Colors.white),
      ),
    );
    ScaffoldMessenger.of(context).clearSnackBars();
    return ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
