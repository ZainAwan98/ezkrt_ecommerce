import 'dart:convert';
import 'dart:developer';

import 'package:ezkrt/Models/add_to_wishlist_model.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/create_wishlist_model.dart';
import 'package:ezkrt/Models/wishlist_products_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../Models/get_wishlist_model.dart';
import '../../view/Widgets/expireSessionWidget.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class WishlistApi {
  GetWishlistModel getWishlistModel = GetWishlistModel();
  WishlistProductsModel wishlistProductsModel = WishlistProductsModel();
  AddToWishlistModel addToWishlistModel = AddToWishlistModel();
  CreateWishlistModel createWishlistModel = CreateWishlistModel();
  AuthResponseModel authResponseModel = AuthResponseModel();

/* -------------------------------------------------------------------------- */
/*                               CREATE WISHLIST                                 */
/* -------------------------------------------------------------------------- */

  Future<CreateWishlistModel> createWishlist(String name) async {
    try {
      var response =
          await http.post(Uri.parse(baseUrl + createWishlistEndpoint),
              body: {
                'name': name,
              },
              headers: ApiHeaders().wishlistHeader);

      createWishlistModel = CreateWishlistModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {}
    return createWishlistModel;
  }

/* -------------------------------------------------------------------------- */
/*                               GET WISHLIST                                 */
/* -------------------------------------------------------------------------- */
  Future<GetWishlistModel> getWishList(
      {int? pageNumber, String? productId}) async {
    String url = '';
    if (pageNumber != null) {
      url =
          "$baseUrl$getWishlistEndpoint&p=$pageNumber&n=5&id_product=$productId";
    } else if (productId != null) {
      url = "$baseUrl$getWishlistEndpoint&id_product=$productId";
    } else {
      
      url = "$baseUrl$getWishlistEndpoint";
    }
    var response = await http.get(Uri.parse(url), headers: {
      'Content-Type': 'application/json',
      'Authorization':
          "Bearer ${sharedPreferencesService.getString('loginToken')}",
      'Installation-Id': installationId
    });
    if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    }
    if (kDebugMode) {
      log(response.body.toString());
      log("this is called ${response.request}");
    }

    getWishlistModel = GetWishlistModel.fromJson(
      jsonDecode(response.body),
    );
    return getWishlistModel;
  }
  /* -------------------------------------------------------------------------- */
  /*                            GET WISHLIST PRODUCTS                           */
  /* -------------------------------------------------------------------------- */

  Future<WishlistProductsModel> getWishListProducts(String wishlistId) async {
    var response =
        await http.post(Uri.parse(baseUrl + wishlistProductsEndpoint),
            body: {
              'id_wishlist': wishlistId,
            },
            headers: ApiHeaders().wishlistHeader);
    if (kDebugMode) {
      log(response.body);
    }
    wishlistProductsModel = WishlistProductsModel.fromJson(
      returnResponseJson(response),
    );
    return wishlistProductsModel;
  }

/* -------------------------------------------------------------------------- */
/*                               ADD TO WishList                              */
/* -------------------------------------------------------------------------- */

  Future<AddToWishlistModel> addToWishlist(Map<String, String> body) async {
    try {
      var response = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + addToWishlistEndpoint));
      response.fields.addAll(body);

      response.headers.addAll(
        ApiHeaders().addToCartHeaders,
      );

      http.StreamedResponse result = await response.send();

      if (result.statusCode == 200) {
        final result1 = await result.stream.bytesToString();
        addToWishlistModel = AddToWishlistModel.fromRawJson(result1);
      } else {
        if (kDebugMode) {
          log("${result.reasonPhrase!} ${result.statusCode}");
        }
      }
      // addToWishlistModel = AddToWishlistModel.fromJson(
      //   returnResponseJson(response),
      // );
    } catch (e) {}
    return addToWishlistModel;
  }
/* -------------------------------------------------------------------------- */
/*                               DELETE WISHLIST                              */
/* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> deleteWishlist(String idWishlist) async {
    try {
      var response =
          await http.post(Uri.parse(baseUrl + deleteWishlistEndpoint),
              body: {
                'id_wishlist': idWishlist,
              },
              headers: ApiHeaders().wishlistHeader);
      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("wishlist error: $e");
      }
    }
    return authResponseModel;
  }

  /* -------------------------------------------------------------------------- */
  /*                               DELETE WISHLIST                              */
  /* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> deleteWishlistProducts(
      Map<String, String> body) async {
    var headers = {
      'Authorization':
          'Bearer ${sharedPreferencesService.getString('loginToken')}',
      'Accept': 'application/json',
      'Installation-Id':
          sharedPreferencesService.getString('installationId').toString(),
    };
    try {
      var response = await http.post(
          Uri.parse(baseUrl + deleteProductFromWishlistEndpoint),
          body: body,
          headers: headers);
      if (kDebugMode) {
        log(response.body.toString());
      }
      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("$e");
      }
    }
    return authResponseModel;
  }

  Future<AuthResponseModel> renameWishlist(Map<String, String> body) async {
    try {
      var response = await http.post(
          Uri.parse(baseUrl + renameWishlistEndpoint),
          body: body,
          headers: ApiHeaders().wishlistHeader);

      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("$e");
      }
    }
    return authResponseModel;
  }

  Future<AuthResponseModel> cartFromWishlist(
      Map<String, String> body, String endpoint) async {
    try {
      var response = await http.post(Uri.parse(baseUrl + endpoint),
          body: body, headers: ApiHeaders().wishlistHeader);
      if (kDebugMode) {
        log(body.toString());
        log(response.body);
      }
      if (response.statusCode == 200) {
        authResponseModel = AuthResponseModel.fromJson(
          returnResponseJson(response),
        );
      }
      if (response.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        final responseJson = jsonDecode(response.body);
        if (responseJson != null && responseJson['message'] != null) {
          authResponseModel.message = responseJson["message"];
        }
      }
    } catch (e) {
      if (kDebugMode) {
        log("..$e");
      }
    }
    return authResponseModel;
  }
}
