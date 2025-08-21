import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/Api%20Response/home_page_call.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/seller_model.dart';
import 'package:http/http.dart' as http;

class SellerAPi {
  SellerModel sellerResponseModel = SellerModel();

  Future<SellerModel> getSellerData(String apiUrlSlug, String idSeller) async {
    try {
      var response = await http
          .post(Uri.parse('$baseUrl$apiUrlSlug&id_seller=$idSeller'), headers: {
        'Installation-Id': sharedPreferencesService.getString('installationId'),
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      });
      log(response.request!.url.toString());
      sellerResponseModel = SellerModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      rethrow;
    }
    return sellerResponseModel;
  }
}
