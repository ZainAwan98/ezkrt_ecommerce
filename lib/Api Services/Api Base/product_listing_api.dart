/*
 * File: product_listing_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Models/product_listing_model.dart';
import '../../Utils/app_logs.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class ProductListingApi {
  ProductListingModel productListingModel = ProductListingModel();

  Future<ProductListingModel> getProductListingDetail(Map<String, String> body,
      String order, String resultsperPage, int page) async {
    try {
      var response = await http.post(
        Uri.parse(
            "$baseUrl$productListingEndpoint&page=$page&resultsPerPage=$resultsperPage&order=$order"),
        body: body,
        headers: {
          'Authorization':
              "Bearer ${sharedPreferencesService.getString('loginToken')}",
          'Accept': 'application/json',
          // 'Authorization': productionAuth,
          'Installation-Id': installationId
        },
      );
      if (response.statusCode == 200) {
        productListingModel = ProductListingModel.fromJson(
          returnResponseJson(response),
        );
      } else {}
    } catch (e) {
      log("search error: $e");
    }
    return productListingModel;
  }

  Future<ProductListingModel> getRandomListing(
      String method, Map<String, String> body) async {
    try {
      var response = await http.post(
        Uri.parse("$baseUrl$method"),
        body: body,
        headers: {
          'Authorization':
              "Bearer ${sharedPreferencesService.getString('loginToken')}",
          'Accept': 'application/json',
          // 'Authorization': productionAuth,
          'Installation-Id':
              sharedPreferencesService.getString('installationId')
        },
      );
      if (response.statusCode == 200) {
        productListingModel = ProductListingModel.fromJson(
          returnResponseJson(response),
        );
      } else {}

      AppLogs.applog("This is random request body", response.body);
    } catch (e) {
      if (kDebugMode) {
        log("message random listing ${e.toString()}");
      }
    }

    return productListingModel;
  }

  Future<ProductListingModel> getPaginationData(
    Map<String, String> body,
    String category,
  ) async {
    // try {
    var response = await http.post(
      Uri.parse("$baseUrl$category"),
      body: body,
      headers: {
        'Authorization':
            "Bearer ${sharedPreferencesService.getString('loginToken')}",
        'Accept': 'application/json',
        // 'Authorization': productionAuth,
        'Installation-Id': installationId
      },
    );
    if (kDebugMode) {
      log("pagination request:${response.request}");
    }
    // log("pagination Result:${response.body}");

    productListingModel = ProductListingModel.fromJson(
      returnResponseJson(response),
    );
    // } catch (e) {
    //   log("message $e");
    // }
    return productListingModel;
  }
}
