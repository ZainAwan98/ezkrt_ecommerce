/*
 * File: recover_account_main_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/view/Widgets/Registration/signup_guest_widget.dart';
import 'package:ezkrt/view/screens/recover_with_email_screen.dart';
import 'package:ezkrt/view/screens/recover_with_mobile_screen.dart';
import 'package:ezkrt/view/screens/registration_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class RecoverAccountMainScreen extends StatefulWidget {
  PersistentTabController controller = PersistentTabController();
  RecoverAccountMainScreen(this.controller, {super.key});

  @override
  State<RecoverAccountMainScreen> createState() =>
      _RecoverAccountMainScreenState();
}

class _RecoverAccountMainScreenState extends State<RecoverAccountMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            children: [
              size3,
              Padding(
                padding: padding5,
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: 1.h),
                        child: Icon(
                          Icons.arrow_back,
                          size: 5.h,
                        ),
                      ),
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
              size5,
              Text(
                "Recover Your Account!",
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
                "Your best online shopping experience\n is just a few steps away!",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontSize: 11.sp,
                    color: AppColors.kgrey77),
                textAlign: TextAlign.center,
              ),
              size3,
              RegistrationPhaseButton(
                title: "Email Address",
                color: AppColors.kEmailButtonBlue,
                ontap: () {
                  nextScreen(
                      context, RecoverwithEmailScreen(widget.controller));
                },
                icon: Icons.email,
                iconVisible: true,
              ),
              size3,
              RegistrationPhaseButton(
                title: "Mobile OTP",
                color: AppColors.kred,
                icon: Icons.phone,
                ontap: () {
                  nextScreen(
                      context, RecoverWithMobileScreen(widget.controller));
                },
                iconVisible: true,
              ),
              size4,
              RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: sans11.copyWith(
                    color: AppColors.kgrey77,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Register',
                      style: sans11.copyWith(color: AppColors.kblue),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          nextScreen(context, const RegistrationScreen());
                        },
                    ),
                  ],
                ),
              ),
              size3,
              const SignUpGuestWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
