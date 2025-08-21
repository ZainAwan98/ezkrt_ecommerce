import 'dart:developer';

import 'package:ezkrt/Models/login_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Models/auth_reponse_model.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class VerifyOTPBaseClass {
  AuthResponseModel authResponseModel = AuthResponseModel();
  LoginRepsonseModel loginRepsonseModel = LoginRepsonseModel();
  AuthResponseModel sendOTPModel = AuthResponseModel();

  /* -------------------------------------------------------------------------- */
  /*                              SEND OTP FUNCTION                             */
  /* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> sendOTPRequest(
    String countryID,
    String phone,
    String type,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + sendOTPEndpoint),
        body: {
          'id_country': countryID,
          'phone_number': phone,
          'type': type,
        },
        headers: ApiHeaders().wishlistHeader,
      );
      log(response.body);
      sendOTPModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("Send OTP request error:$e ");
      }
    }

    return sendOTPModel;
  }

/* -------------------------------------------------------------------------- */
/*                               VERIFY FUNTION                               */
/* -------------------------------------------------------------------------- */
  Future<LoginRepsonseModel> verifyOTPRequest(
      String otp, String type, String phone, String countryID) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + verifyOTPEndpoint),
        body: {
          'type': type,
          'id_country': countryID,
          'phone_number': phone,
          'otp': otp,
        },
        headers: type == "update-profile"
            ? ApiHeaders().wishlistHeader
            : ApiHeaders.apiHeaders,
      );
      if (kDebugMode) {
        log("This is verify otp body:${response.body}");
      }

      loginRepsonseModel = LoginRepsonseModel.fromJson(
        returnResponseJson(response),
      );
      if (loginRepsonseModel.status == 200) {
        if (type == "forgotpassword") {}
        if (type == "update-profile") {
          return loginRepsonseModel;
        } else {
          sharedPreferencesService.setString(
              "loginToken", loginRepsonseModel.data?.token.toString() ?? "");
          sharedPreferencesService.setString(
              'name', loginRepsonseModel.data!.firstname.toString());
        }
      } else {
        loginRepsonseModel = LoginRepsonseModel.fromJson(
          returnResponseJson(response),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        log("OTP  Failed $e");
      }
    }

    return loginRepsonseModel;
  }
}
