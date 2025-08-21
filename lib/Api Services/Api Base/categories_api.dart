/*
 * File: categories_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:25/04/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Models/categories_response_model.dart';
import 'package:http/http.dart' as http;

import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class CategoriesApi {
  CategoriesModel categoriesModel = CategoriesModel();

  Future<CategoriesModel> getCategoriesList() async {
    var response = await http.get(Uri.parse(baseUrl + categoriesEndpoint),
        headers: ApiHeaders.apiHeaders);
    categoriesModel = CategoriesModel.fromJson(
      returnResponseJson(response),
    );
    return categoriesModel;
  }
}
