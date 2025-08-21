/*
 * File: facebook_sign_in_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:26/09/2024.
 */

// Your Dart code goes here

import 'dart:developer';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import '../../view/OnBoard/facebookLoginErrorWidget.dart';

class FacebookSocialLogin {
  checkIfIsLogged() async {
    final accessToken = await FacebookAuth.instance.accessToken;
    if (accessToken != null) {
      debugPrint("is Logged:::: ${(accessToken.toJson())}");
      // now you can call to  FacebookAuth.instance.getUserData();
      final userData = await FacebookAuth.instance.getUserData();
      debugPrint(userData.entries.first.toString());
      return accessToken;
    }
  }

  Future<FacebookResult> login(status) async {
    final LoginResult result;
    try {
      if (Platform.isIOS) {
        result = await FacebookAuth.instance.login(
          permissions: ["email", "public_profile"],
          loginTracking: status == TrackingStatus.authorized
              ? LoginTracking.enabled
              : LoginTracking.limited,
        );
      } else {
        result = await FacebookAuth.instance.login(
          permissions: ["email", "public_profile"],
        );
      }

      if (result.status == LoginStatus.success) {
        log(result.accessToken.toString());
        // get the user data
        // by default we get the userId, email,name and picture
        final userData = await FacebookAuth.instance.getUserData();
        //print the user data for debugging
        if (kDebugMode) {
          debugPrint('Access token: ${userData["id"]}');
        }

        // Get email (since we request email permission)
        final email = userData["email"];
        //Get userId from facebook
        final userId = userData["id"];

        // Get Name from facebook
        final name = userData["name"];
        final firstName = name.split(' ').first;
        final lastName = name.split(' ').last;
        // Checking condition that everything receives nothing null or empty
        // Future.delayed(const Duration(seconds: 0), () {
        if (email == null ||
            email.isEmpty ||
            name!.isEmpty ||
            name == null ||
            userId.isEmpty ||
            userId == null) {
          FacebookLoginErrorWidget().error();
        } else {
          FacebookResult facebookResult =
              FacebookResult("$firstName", "$lastName", email, userId, false);

          return facebookResult;
        }
        // });
      } else if (result.status == LoginStatus.cancelled) {
        if (kDebugMode) {
          FacebookLoginErrorWidget().error();
        }
        FacebookResult facebookResult = FacebookResult("", "", "", "", true);
      } else if (result.status == LoginStatus.failed) {
        FacebookResult facebookResult = FacebookResult("", "", "", "", true);
        FacebookLoginErrorWidget().error();
        return facebookResult;
      }
    } catch (e) {
      FacebookLoginErrorWidget().error();
      FacebookResult facebookResult = FacebookResult("", "", "", "", true);
      debugPrint(facebookResult.toString());
      return facebookResult;
    }
    return FacebookResult('', '', '', '', true);
  }

  logOut() async {
    var result = await FacebookAuth.i.logOut();
    return result;
  }
}

class FacebookResult {
  final String firstname;
  final String lastName;
  final String email;
  final String id;
  bool error = false;
  FacebookResult(
      this.firstname, this.lastName, this.email, this.id, this.error);
}
