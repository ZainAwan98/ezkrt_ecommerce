/*
 * File: smart_search_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:10/08/2023.
 */

// Your Dart code goes here

import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Models/product_smart_search_model.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class ProductSmartSearch {
  ProductSmartSearchModel productSmartSearchModel = ProductSmartSearchModel();

  //Get Search Data from API
  Future<ProductSmartSearchModel> getSearchData(
    String s,
    String idLang,
    String idCategory,
    String resultsPerPage,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + productSmartSearchEndpoint),
        //Body to send with post request
        body: {
          's': s,
          'id_lang': '1',
          'resultsPerPage': '15',
        },
        //Headers
        headers: ApiHeaders().getSearchDataHeaders,
      );

      // Parsing data to model from json
      productSmartSearchModel = ProductSmartSearchModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("get search data Error: $e");
      }
    }

    return productSmartSearchModel;
  }
}
