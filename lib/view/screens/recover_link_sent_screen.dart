/*
 * File: recover_link_sent_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/internet_connection_manager.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';
import '../presistent Bottom Nav/nav_bar.dart';

class RecoverLinkSentScreen extends StatefulWidget {
  PersistentTabController persistentTabController = PersistentTabController();
  RecoverLinkSentScreen(this.persistentTabController, {super.key});

  @override
  State<RecoverLinkSentScreen> createState() => _RecoverLinkSentScreenState();
}

class _RecoverLinkSentScreenState extends State<RecoverLinkSentScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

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
            "Recovery Link Sent!",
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
              //     LoginHomeScreen(controller: widget.persistentTabController));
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
              widget.persistentTabController.jumpToTab(0);
            },
            title: "Shop Now",
            color: AppColors.kred,
          ),
        ],
      )),
    );
  }
}
