/*
 * File: forgot_password_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kwhite,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                  "Reset Password",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.kgrey77),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Text(
                  "Set a new password for your account so you can access the app and all the features.",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 11.sp,
                      color: AppColors.kgrey77),
                  textAlign: TextAlign.center,
                ),
                size3,

                TextField(
                  controller: emailController,
                  onSubmitted: (val) {
                    if (val == "abc") {}
                  },
                  obscureText: true,
                  decoration: InputDecoration(
                      hintText: "Enter new Password",
                      hintStyle: TextStyle(
                        fontSize: 9.sp,
                        color: AppColors.kgrey77,
                        fontFamily: 'Calibri',
                      ),
                      errorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.kred)),
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        size: 10.sp,
                      ),
                      suffixIcon: Icon(
                        Icons.remove_red_eye_outlined,
                        size: 10.sp,
                      )),
                ),
                TextField(
                  controller: emailController,
                  onSubmitted: (val) {
                    if (val == "abc") {}
                  },
                  obscureText: true,
                  decoration: InputDecoration(
                      hintText: "Confirm New Password",
                      hintStyle: TextStyle(
                        fontSize: 9.sp,
                        color: AppColors.kgrey77,
                        fontFamily: 'Calibri',
                      ),
                      errorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.kred)),
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        size: 10.sp,
                      ),
                      suffixIcon: Icon(
                        Icons.remove_red_eye_outlined,
                        size: 10.sp,
                      )),
                ),
                size1,
                // TextFormField(),
                Text(
                  "Passwords should be of minimum 8 characters, a mix of upper and lowercase letters, numbers, and special characters.",
                  style: sans10,
                ),
                size2,
                RegistrationPhaseButton(
                    ontap: () {},
                    title: "Reset Password",
                    color: AppColors.kEmailButtonBlue),
                SizedBox(
                  height: 5.h,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.headset_mic,
                      size: 15.sp,
                    ),
                    SizedBox(
                      width: 1.w,
                    ),
                    InkWell(
                      onTap: () {
                        pushScreen(context, screen: const FaqsScreen());
                      },
                      child: Text(
                        AppStrings().needhelpQuestionMark,
                        style: TextStyle(
                            fontFamily: 'Calibri',
                            color: AppColors.kgrey77,
                            fontSize: 12.sp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
