/*
 * File: product_detail_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:11/09/2024.
 */

// Your Dart code goes here

import 'dart:developer';

import 'package:ezkrt/Models/product_detail_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class ProductDetailApi {
  ProductDetailModel productDetailModel = ProductDetailModel();

  Future<ProductDetailModel> getProductDetail(
      String productID, Map<String, String> body) async {
    // try {
    var response = await http.post(
        Uri.parse(baseUrl + productDetailEndpoint + productID),
        body: body,
        headers: {
          'Authorization':
              "Bearer ${sharedPreferencesService.getString('loginToken')}",
          // 'Authorization': productionAuth,
          'Installation-Id':
              sharedPreferencesService.getString('installationId')
        });
    if (kDebugMode) {
      log(response.request.toString());
    }

    if (response.statusCode == 404) {
      productDetailModel = ProductDetailModel.fromRawJson(response.body);
      if (kDebugMode) {
        log(response.body);
        log(productDetailModel.status.toString());
        log(productDetailModel.message.toString());
      }
    } else {
      productDetailModel = ProductDetailModel.fromJson(
        returnResponseJson(response),
      );
    }
    // } catch (e) {
    //   if (kDebugMode) log("Product detail error: $e");
    // }

    return productDetailModel;
  }
}
