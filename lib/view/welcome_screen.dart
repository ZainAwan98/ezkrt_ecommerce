/*
 * File: welcome_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/view/screens/login_phone_screen.dart';
import 'package:ezkrt/view/screens/registration_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../Utils/controller_singelton.dart';
import '../Utils/sized_boxes.dart';
import '../Utils/text_styles.dart';
import 'OnBoard/login_with_email_screen.dart';
import 'Widgets/Registration/registration_phase_button.dart';
import 'Widgets/Registration/signup_guest_widget.dart';

class LoginHomeScreen extends StatefulWidget {
  const LoginHomeScreen({super.key});
  @override
  State<LoginHomeScreen> createState() => _LoginHomeScreenState();
}

class _LoginHomeScreenState extends State<LoginHomeScreen> {
  final controller = persistentTabControllerSingleton.controller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                size3,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: 5.h,
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Image.asset(
                    "assets/icons/ezkrt_logo.png",
                    height: 21.h,
                    width: 44.w,
                  ),
                ),
                size1,
                Text(
                  "Login to Your Account",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.kgrey77),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Text(
                  "Your best online shopping experience is just a few steps away!",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 12.sp,
                      color: AppColors.kgrey),
                  textAlign: TextAlign.center,
                ),
                size3,
                RegistrationPhaseButton(
                  title: "Email Address",
                  color: AppColors.kEmailButtonBlue,
                  ontap: () {
                    pushScreen(context,
                        screen: const LoginwithEmail(), withNavBar: false);
                  },
                  icon: Icons.email,
                  iconVisible: true,
                ),
                SizedBox(
                  height: 3.5.h,
                ),
                RegistrationPhaseButton(
                  title: "Mobile OTP",
                  color: AppColors.kred,
                  icon: Icons.phone,
                  ontap: () {
                    pushScreen(context,
                        screen: PhoneSignUpScreen(), withNavBar: false);
                  },
                  iconVisible: true,
                ),
                size5,
                RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: sans11.copyWith(
                      color: AppColors.kgrey77,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                          text: 'Register',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              nextScreen(context, const RegistrationScreen());
                            },
                          style: sans11.copyWith(color: AppColors.kblue)),
                    ],
                  ),
                ),
                size2,
                Text(
                  "OR",
                  style: sans12light,
                ),
                size2,
                const SignUpGuestWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
