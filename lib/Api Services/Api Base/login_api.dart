/*
 * File: login_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:25/04/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/login_response_model.dart';
import 'package:ezkrt/Utils/getter_setter.dart';
import 'package:flutter/foundation.dart';
// import 'package:flutter_login_facebook/flutter_login_facebook.dart';
import 'package:http/http.dart' as http;

import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class LoginApi {
  final sharedPreferencesService = SharedPreferencesService();

  LoginRepsonseModel loginRepsonseModel = LoginRepsonseModel();
  AuthResponseModel authResponseModel = AuthResponseModel();

  Future<LoginRepsonseModel> logIn(String email, String password) async {
    loginRepsonseModel = LoginRepsonseModel();
    if (kDebugMode) {
      log("login function called");
    }
    var headers = {
      'Installation-Id': installationId,
      'Authorization': 'Basic ZXprcnRhZG1pbjpJITJrMlF6Mm85',
    };
    try {
      var response = await http.post(
        Uri.parse(baseUrl + loginEndpoint),
        body: {
          'email': email,
          'password': password,
        },
        // headers: ApiHeaders.registrationHeaders,
        headers: headers,
      );

      if (response.statusCode == 200) {
        if (kDebugMode) {
          log(response.body);
        }
        loginRepsonseModel = LoginRepsonseModel.fromJson(
          returnResponseJson(response),
        );

        sharedPreferencesService.setString(
            'loginToken', loginRepsonseModel.data?.token.toString() ?? "");
        sharedPreferencesService.setString('cookies',
            response.headers['set-cookie']!.split(';').first.toString());
        sharedPreferencesService.getString('loginToken');
        sharedPreferencesService.setString(
            'name', loginRepsonseModel.data!.firstname.toString());
        // log(box.read("loginToken"));
      } else {
        loginRepsonseModel =
            LoginRepsonseModel.fromJson(returnResponseJson(response));
      }
    } catch (e) {}

    return loginRepsonseModel;
  }

  Future logOut(context) async {
    authResponseModel = AuthResponseModel();
    // final fb = FacebookLogin();

    try {
      var response = await http.post(
        Uri.parse(baseUrl + logoutEndpoint),
        headers: {
          'Authorization':
              "Bearer ${sharedPreferencesService.getString('loginToken')}",
          // 'Authorization': productionAuth,
          'Installation-Id':
              sharedPreferencesService.getString('installationId')
        },
      );

      if (response.statusCode == 200) {
        sharedPreferencesService.removeString("loginToken");
        sharedPreferencesService.removeString("cart_Id");
        sharedPreferencesService.removeString("name");
        // Restart.restartApp(webOrigin: '[your main route]');
        if (kDebugMode) {
          log(response.body);
        }
        authResponseModel = AuthResponseModel.fromJson(
          returnResponseJson(response),
        );
        // TODO: Facebook implementation here
        // await fb.logOut();
      } else {
        loginRepsonseModel =
            LoginRepsonseModel.fromJson(returnResponseJson(response));
        return loginRepsonseModel;
      }
    } catch (e) {
      if (kDebugMode) {
        log("LogOut Error: $e");
      }
    }
    return loginRepsonseModel;
  }

  socialLogin(String firstName, String lastName, String email, String accountId,
      String type)
  // {
  // GoogleLogin().handleSignIn().then((value)
  async {
    var headers = {
      'Content-Type': 'application/json',
      'Installation-Id': installationId,
    };
    var request =
        http.MultipartRequest('POST', Uri.parse('${baseUrl}social-register'));
    request.fields.addAll({
      'firstname': firstName,
      'lastname': lastName,
      'email': email,
      'type': type,
      'account_id': accountId
    });

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var result = await response.stream.bytesToString();
    if (response.statusCode == 200) {
      if (kDebugMode) {
        log(result);
      }
      loginRepsonseModel = LoginRepsonseModel.fromRawJson(result);

      sharedPreferencesService.setString(
          'loginToken', loginRepsonseModel.data?.token.toString() ?? "");

      sharedPreferencesService.getString('loginToken');
      sharedPreferencesService.setString(
          'name', loginRepsonseModel.data!.firstname.toString());
    } else {
      loginRepsonseModel = LoginRepsonseModel.fromRawJson(result);
      if (kDebugMode) {
        log(response.reasonPhrase.toString());
      }
    }
    return loginRepsonseModel;
  }
}
