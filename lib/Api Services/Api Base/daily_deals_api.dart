/*
 * File: daily_deals_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/daily_deals_response_model.dart';
import 'package:http/http.dart' as http;

import '../Api Response/home_page_call.dart';

class DailyDealsAPi {
  DailyDealsResponseModel dailyDealsResponseModel = DailyDealsResponseModel();

  Future<DailyDealsResponseModel> getDailyDeals(String apiUrlSlug) async {
    try {
      var response = await http.get(
          Uri.parse(baseUrl + urlapimethod + apiUrlSlug),
          headers: ApiHeaders.apiHeaders);

      dailyDealsResponseModel = DailyDealsResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {}

    return dailyDealsResponseModel;
  }
}
