/*
 * File: installation_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:25/04/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/installation_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Utils/getter_setter.dart';

class BaseInstallationApi {
  // final box = GetStorage();
  final sharedPreferencesService = SharedPreferencesService();

  InstallationRepsonseModel installationRepsonseModel =
      InstallationRepsonseModel();

  Future<InstallationRepsonseModel> installApi(
    String appId,
    String appVersion,
    String deviceType,
    String locale,
    String timeZone,
    String osVerios,
    String deviceBrand,
    String deviceToken,
  ) async {
    var request = http.MultipartRequest(
        'POST',
        Uri.parse(
          baseUrl + installationEndpoint,
        ));
    if (kDebugMode) {
      log({
        "app_id": appId,
        "app_version": appVersion,
        "device_type": deviceType,
        "locale": locale,
        "timezone": timeZone,
        "os_version": osVerios,
        "device_brand": deviceBrand,
        "device_id": deviceToken
      }.toString());
    }
    request.fields.addAll({
      "app_id": appId,
      "app_version": appVersion,
      "device_type": deviceType,
      "locale": locale,
      "timezone": timeZone,
      "os_version": osVerios,
      "device_brand": deviceBrand,
      "device_id": deviceToken
    });

    request.headers.addAll(ApiHeaders.installationHeaders);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var result = await response.stream.bytesToString();
      installationRepsonseModel = InstallationRepsonseModel.fromRawJson(result);

      if (installationRepsonseModel.data != null) {
        sharedPreferencesService.setString(
            "installationId", installationRepsonseModel.data!.id.toString());
        sharedPreferencesService.setString(
            "installationBody",
            {
              "app_id": appId,
              "app_version": appVersion,
              "device_type": deviceType,
              "locale": locale,
              "timezone": timeZone,
              "os_version": osVerios,
              "device_brand": deviceBrand,
              "device_id": deviceToken
            }.toString());
        if (kDebugMode) {
          log(response.headers.toString());
        }
        return installationRepsonseModel;
      }
    } else {
      if (kDebugMode) {
        log(response.statusCode.toString());
      }
    }
    return installationRepsonseModel;
  }
}
