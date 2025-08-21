/*
 * File: contact_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:http/http.dart' as http;

import '../../view/Widgets/expireSessionWidget.dart';
import '../api_urls.dart';

class ContactApi {
  AuthResponseModel authResponseModel = AuthResponseModel();
  Future<AuthResponseModel> submitContact(Map<String, String> body) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(baseUrl + contactEndpoint));
    request.fields.addAll(body);

    request.headers.addAll(ApiHeaders().addToCartHeaders);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      final result = await response.stream.bytesToString();

      authResponseModel = AuthResponseModel.fromRawJson(result);
      if (authResponseModel.error == false) {
        return authResponseModel;
      }
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    } else {}

    return authResponseModel;
  }
}
