/*
 * File: sign_up_successful.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class SigUpSuccessful extends StatelessWidget {
  const SigUpSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          size5,
          Center(
            child: Image.asset(
              "assets/icons/ezkrt_logo.png",
              height: 21.h,
              width: 44.w,
            ),
          ),
          size5,
          Text(
            "Sign Up Successful!",
            style: TextStyle(
                fontFamily: 'Calibri',
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.kred),
          ),
          SizedBox(
            height: 1.h,
          ),
          Text(
            "Ready to explore a new world of online\nshopping?",
            style: TextStyle(
                fontFamily: 'Calibri',
                fontSize: 11.sp,
                color: AppColors.kgrey77),
            textAlign: TextAlign.center,
          ),
          Image.asset(
            "assets/icons/20.png",
            height: 37.h,
            width: 81.w,
          ),
          SizedBox(
            height: 1.h,
          ),
          RegistrationPhaseButton(
            ontap: () {},
            title: "Shop Now",
            color: AppColors.kred,
          ),
        ],
      )),
    );
  }
}
