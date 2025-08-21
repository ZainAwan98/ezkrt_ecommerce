/*
 * File: forgot_password_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:25/04/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/Api%20Response/home_page_call.dart';
import 'package:ezkrt/Models/forgot_password_model.dart';
import 'package:http/http.dart' as http;

import '../../view/Widgets/expireSessionWidget.dart';
import '../api_urls.dart';

class ForgotPasswordApi {
  RecoverPasswordModel recoverPasswordModel = RecoverPasswordModel();
  Future<RecoverPasswordModel> resetPassword(
      String recoveryId, String type, String countryID) async {
    var response = await http.post(
        Uri.parse(
          baseUrl + forgetPasswordEndopoint,
        ),
        body: {
          'recovery_type_id': recoveryId,
          'type': type,
          'id_country': countryID
        },
        headers: ApiHeaders.apiHeaders);

    recoverPasswordModel =
        RecoverPasswordModel.fromJson(returnResponseJson(response));
    if (response.statusCode == 200 && recoverPasswordModel.error == false) {
      return recoverPasswordModel;
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    } else {
      
    }
    return recoverPasswordModel;
  }
}
