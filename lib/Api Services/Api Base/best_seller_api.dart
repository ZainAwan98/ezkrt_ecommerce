/*
 * File: best_seller_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Models/best_seller_response_model.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:http/http.dart' as http;

import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class BestSellerAPi {
  BestSellerResponseModel bestSellerResponseModel = BestSellerResponseModel();
  Future<BestSellerResponseModel> getBestSellereData(String apiUrlSlug) async {
    try {
      // log(" this is api url slug: $apiUrlSlug");
      var response = await http.get(Uri.parse(baseUrl + apiUrlSlug), headers: {
        'Installation-Id': installationId,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      });
      bestSellerResponseModel = BestSellerResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("Best seller api error:", " $e");
    }
    return bestSellerResponseModel;
  }
}
