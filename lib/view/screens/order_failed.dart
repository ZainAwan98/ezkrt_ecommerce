/*
 * File: order_failed.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class OrderFailed extends StatefulWidget {
  const OrderFailed({super.key});

  @override
  State<OrderFailed> createState() => _OrderFailedState();
}

class _OrderFailedState extends State<OrderFailed> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: [
                const LogoAndBackWidget(),
                size2,

                /* -------------------------------------------------------------------------- */

                /*                                    TITLE                                   */

                /* -------------------------------------------------------------------------- */

                Container(
                  alignment: Alignment.center,
                  color: AppColors.kprofileBackgroundColor,
                  width: 100.w,
                  height: 5.h,
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 10.w, top: 0.5.h),
                        child: Text(
                          "ORDER CONFIRMATION",
                          style: sans12bold,
                        ),
                      ),
                    ],
                  ),
                ),
                size3,
                Image.asset(
                  "assets/icons/cross.png",
                ),
                size1,
                Text(
                  'ORDER FAILED!',
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      color: const Color.fromARGB(255, 222, 6, 6),
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: const Text(
                    textAlign: TextAlign.center,
                    '''Oh snap! Your order was not successful. Please check your information and try again.''',
                    style: TextStyle(
                      fontFamily: 'Calibri',
                      color: Colors.grey,
                    ),
                  ),
                ),
                Image.asset(
                  "assets/icons/23.png",
                  height: 30.h,
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h),
                  child: Text(
                    '''YOUR ORDER WAS NOT SUCCESSFUL!''',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: Colors.red,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "An email has been sent to the registered",
                        style: TextStyle(
                          fontFamily: 'Calibri',
                          color: Colors.grey,
                          fontSize: 9.sp,
                        ),
                      ),
                      TextSpan(
                        text: '''\naddress with more details''',
                        style: TextStyle(
                          fontFamily: 'Calibri',
                          color: Colors.grey,
                          fontSize: 9.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 7.w,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(7.w, 0, 7.w, 0),
                  child: Center(
                    child: BlueRectangleButton2(
                        ontap: () {
                          Navigator.pop(context);
                        },
                        title: "Try Again",
                        color: const Color.fromARGB(255, 222, 6, 6)),
                  ),
                ),
                size4,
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
            )));
  }
}
