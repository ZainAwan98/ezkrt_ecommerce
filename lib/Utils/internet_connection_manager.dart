/*
 * File: internet_connection_manager.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:08/10/2024.
 */

// Your Dart code goes here
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/no_internet_screen.dart';
import 'package:flutter/material.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:sizer/sizer.dart';

class ConnectivityManager extends StatefulWidget {
  final Widget child;
  bool cameFromSplashNoInternet;

  ConnectivityManager(
      {super.key, required this.child, this.cameFromSplashNoInternet = false});

  @override
  _ConnectivityManagerState createState() => _ConnectivityManagerState();
}

class _ConnectivityManagerState extends State<ConnectivityManager> {
  late ConnectivityResult _connectionStatus;
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  bool isNoInternet = false;

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
  }

  _checkConnectivity() async {
    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      final storedStatus =
          sharedPreferencesService.getString('connectivityStatus') ?? '';
      setState(() {
        _connectionStatus = result.first;
      });
      // BuildContext pageCtx = NavigationService.navigatorKey.currentContext!;
      if (storedStatus != result.toString()) {
        sharedPreferencesService.setString(
            'connectivityStatus', result.toString());
        if (_connectionStatus == ConnectivityResult.none) {
          Future.delayed(const Duration(seconds: 1), () {
            if (_connectionStatus == ConnectivityResult.none) {
              setState(() {
                isNoInternet = true;
              });
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NoInternetScreen(),
                ),
              );
            }
          });
        } else if (_connectionStatus == ConnectivityResult.mobile) {
          isNoInternet ? Navigator.of(context).pop() : null;
          // }
          setState(() {
            isNoInternet = false;
          });
        } else if (_connectionStatus == ConnectivityResult.wifi) {
          isNoInternet ? Navigator.of(context).pop() : null;
          setState(() {
            isNoInternet = false;
          });
        }
      }
      // }
    });
  }

  void _displayErrorMotionToast() {
    MotionToast.error(
      title: Text(
        'Network',
        style: sans12bold.copyWith(color: AppColors.kwhite),
      ),
      description: Text(
        'No Internet Connection.',
        style: sans10light.copyWith(color: AppColors.kwhite),
      ),
      position: MotionToastPosition.bottom,
      animationType: AnimationType.fromBottom,
      width: 50.w,
      height: 10.h,
      dismissable: false,
    ).show(context);
  }

  void _displaySuccessMotionToast() {
    MotionToast toast = MotionToast.success(
      title: Text(
        'Network',
        style: sans12bold.copyWith(color: AppColors.kwhite),
      ),
      description: Text(
        'Connection Established.',
        style: sans10light.copyWith(color: AppColors.kwhite),
      ),
      width: 50.w,
      height: 10.h,
      // layoutOrientation: ToastOrientation.ltr,
      animationType: AnimationType.fromBottom,
      position: MotionToastPosition.bottom,
      dismissable: true,
    );
    toast.show(context);
    Future.delayed(const Duration(seconds: 5)).then((value) {
      toast.closeOverlay();
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
