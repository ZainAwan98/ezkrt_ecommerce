/*
 * File: facebookLoginErrorWidget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/navigation_service.dart';
import '../../Utils/text_styles.dart';

class FacebookLoginErrorWidget {
  error() {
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
              'Action Required: Check App Permissions',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Calibri',
                  color: AppColors.kgrey77,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold),
            ),
            content: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text:
                    "Please review the permissions in your Facebook / Google settings and try logging in again. Check our",
                style: sans12light,
                children: <TextSpan>[
                  TextSpan(
                    text: ' FAQs ',
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pop(context);
                        // nextScreen(context, const FaqsScreen());
                        _launchUrlFAQ(
                            "https://ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                      },
                    style: sans12light.copyWith(color: AppColors.blueAccent),
                  ),
                  TextSpan(
                    text:
                        'for further details on how to successfully log in using Facebook / Google.',
                    style: sans12light,
                  ),
                ],
              ),
            ),

            // Text(
            //   'Please review the permissions in your Facebook / Google settings and try logging in again. Check our FAQs for further details on how to successfully log in using Facebook / Google.',
            //   style: sans12light,
            //   textAlign: TextAlign.center,
            // ),
            actions: <Widget>[
              Center(
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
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

  _launchUrlFAQ(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppBrowserView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
