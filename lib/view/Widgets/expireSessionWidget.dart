/*
 * File: expireSessionWidget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/internet_connection_manager.dart';
import '../../Utils/navigation_service.dart';
import '../../Utils/text_styles.dart';
import '../presistent Bottom Nav/nav_bar.dart';

class ExpireSessionWidget {
  expireSession() {
    sharedPreferencesService.removeString('loginToken');
    BuildContext appContext = NavigationService.navigatorKey.currentContext!;
    // Restart.restartApp();

    return showDialog(
        barrierDismissible: false,
        context: appContext,
        builder: (BuildContext context) {
          return AlertDialog(
            shadowColor:
                Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
            title: Text(
              'Session Expired',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Calibri',
                  color: AppColors.kgrey77,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold),
            ),
            content: Text(
              'Your session has expired, please login again',
              style: sans12light,
              textAlign: TextAlign.center,
            ),
            actions: <Widget>[
              Center(
                child: InkWell(
                  onTap: () {
                    sharedPreferencesService.removeString("loginToken");
                    sharedPreferencesService.removeString("cart_Id");
                    sharedPreferencesService.removeString("name");
                    Navigator.pop(context);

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
                    // }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 5.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                        color: AppColors.greenDrak,
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Text(
                      "OK",
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          color: AppColors.white,
                          fontSize: 14.sp),
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }
}
