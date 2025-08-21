/*
 * File: top_bar_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

class HomePageTopbarWidget extends StatelessWidget {
  const HomePageTopbarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Row(
        children: [
          Image.asset(
            "assets/icons/ezkrt_logo.png",
            height: 7.h,
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              nextScreen(context, const NotificationsScreen());
            },
            child: Image.asset(
              "assets/icons/17.png",
              height: 4.h,
            ),
          ),
          InkWell(
            onTap: () {
              pushScreen(context, screen: const FaqsScreen());
            },
            child: Image.asset(
              "assets/icons/18.png",
              height: 4.h,
            ),
          ),
        ],
      ),
    );
  }
}
