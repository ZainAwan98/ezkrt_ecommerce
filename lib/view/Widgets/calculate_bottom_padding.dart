/*
 * File: calculate_bottom_padding.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

double calculateBottomPadding(BuildContext context) {
  double screenHeight = SizerUtil.height;

  // Adjust these values as needed for your layout
  if (screenHeight <= 700) {
    // Small screen (e.g., iPhone 5, SE)
    return 2.7.h;
  } else {
    return 0.8.h;
  }
}
