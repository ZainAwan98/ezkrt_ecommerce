import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
/*
 * File: no_internet_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
class NoInternetScreen extends StatefulWidget {
  const NoInternetScreen({super.key});

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Center(
                  child: Image.asset(
                    "assets/icons/no_wifi.png",
                    height: 10.h,
                  ),
                ),
                SizedBox(
                  height: 3.h,
                ),
                Text(
                  'Network Error',
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      color: const Color.fromARGB(255, 222, 6, 6),
                      fontSize: 20.sp),
                ),
                Image.asset(
                  "assets/icons/21.png",
                  height: 35.h,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(15.w, 5, 10.w, 10),
                  child: Text(
                    'Oh snap! No internet connection detected. Please check your network and try again.',
                    style: TextStyle(fontFamily: 'Calibri', fontSize: 10.sp),
                  ),
                ),
                SizedBox(
                  height: 7.h,
                ),
              ],
            ),
          )),
    );
  }
}
