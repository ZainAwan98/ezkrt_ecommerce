import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/internet_connection_manager.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';
import '../presistent Bottom Nav/nav_bar.dart';

class PasswordUpdatedSuccessfullyScreen extends StatefulWidget {
  const PasswordUpdatedSuccessfullyScreen({super.key});

  @override
  State<PasswordUpdatedSuccessfullyScreen> createState() =>
      _PasswordUpdatedSuccessfullyScreenState();
}

class _PasswordUpdatedSuccessfullyScreenState
    extends State<PasswordUpdatedSuccessfullyScreen> {
  final persistentTabController = persistentTabControllerSingleton.controller;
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
          size1,
          Padding(
            padding: padding5,
            child: Text(
              "Password Updated\nSuccesfully!",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Calibri',
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.kred),
            ),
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
            "assets/icons/16.png",
            height: 37.h,
            width: 81.w,
          ),
          SizedBox(
            height: 1.h,
          ),
          RegistrationPhaseButton(
            ontap: () {
              // replaceScreen(context,
              //     HomeScreen(controller: widget.persistentTabController));

              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ConnectivityManager(
                      child: BootomNaviBar(
                        cameFromSplash: true,
                      ),
                    ),
                  ),
                  (route) => false);
              persistentTabController.jumpToTab(0);
            },
            title: "Shop Now",
            color: AppColors.kred,
          ),
        ],
      )),
    );
  }
}
