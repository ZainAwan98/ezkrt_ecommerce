import 'dart:developer';

import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Models/gender_response_model.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class RegistrationApi {
  AuthResponseModel authResponseModel = AuthResponseModel();
  GenderResponseModel genderResponseModel = GenderResponseModel();

  Future<AuthResponseModel> sendRegistrationData(
    String firstName,
    String lastname,
    String email,
    String password,
    String phone,
    String countryID,
    String genderID,
    String psgdpr,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + registerEndpoint),
        body: {
          'firstname': firstName,
          'lastname': lastname,
          'email': email,
          'password': password,
          'phone_number': phone,
          'id_country': countryID,
          'id_gender': genderID,
          'psgdpr': psgdpr
        },
        headers: ApiHeaders.registrationHeaders,
      );
      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log(e.toString());
      }
    }

    return authResponseModel;
  }
}
