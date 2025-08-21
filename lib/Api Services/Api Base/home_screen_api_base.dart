/*
 * File: home_screen_api_base.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/home_page_model.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../Api Response/home_page_call.dart';

class HomeScreenAPi {
  DynamicHomePageModel homePageModel = DynamicHomePageModel();

  Future<DynamicHomePageModel> getHomePageData(String endPoint) async {
    try {
      log(baseUrl + endPoint);
      var response = await http.get(Uri.parse(baseUrl + endPoint),
          headers: ApiHeaders.apiHeaders);

      homePageModel = DynamicHomePageModel.fromJson(
        returnResponseJson(response),
      );

      AppLogs.debugPrint(
          "installation ID:${sharedPreferencesService.getString('installationId')}");
      AppLogs.debugPrint(ApiHeaders.apiHeaders.toString());
      AppLogs.debugPrint(response.headers.toString());
      AppLogs.debugPrint(response.body.toString());
    } catch (e) {
      if (kDebugMode) {
        print("Home api error: $e");
      }
    }

    return homePageModel;
  }
}
