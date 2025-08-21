/*
 * File: home_page_call.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:26/09/2024.
 */

// Your Dart code goes here
import 'dart:convert';
import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/navigation_service.dart';
import 'package:ezkrt/view/Widgets/expireSessionWidget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

returnResponseJson(http.Response response) {
  bool isDialogShowing = false;
  switch (response.statusCode) {
    case 200:
      var responseJson = jsonDecode(response.body);
      return responseJson;

    case 400:
      var responseError = jsonDecode(response.body.toString());
      return responseError;

    case 401:
      var responseError = jsonDecode(response.body.toString());
      if (kDebugMode) {
        log("Error is 401 : ${sharedPreferencesService.getString('loginToken').toString()}");
      }
      sharedPreferencesService.removeString('loginToken');
      BuildContext appContext = NavigationService.navigatorKey.currentContext!;
      // Restart.restartApp(webOrigin: '[your main route]');

      if (!isDialogShowing) {
        isDialogShowing = true;
        return ExpireSessionWidget().expireSession();
      }

    case 500:
      var responseError = jsonDecode(response.body.toString());
      return responseError;

    case 422:
      var responseError = jsonDecode(response.body);
      return responseError;

    default:
      return Exception("Error ${response.statusCode.toString()}");
  }
}
