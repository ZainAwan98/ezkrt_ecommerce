import 'dart:developer';

import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/get_cart_model.dart';
import 'package:ezkrt/Models/saved_cart_detail_model.dart';
import 'package:ezkrt/Models/saved_cart_list_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../view/Widgets/expireSessionWidget.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class SavedCartApi {
  GetCartModel getCartModel = GetCartModel();
  AuthResponseModel authResponseModel = AuthResponseModel();
  SavedCartDetailModel savedCartDetailModel = SavedCartDetailModel();
  SaveCartListModel saveCartListModel = SaveCartListModel();
  Future<AuthResponseModel> saveCart(
    String idCart,
    String cartName,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + saveCartEndpoint),
        body: {
          'id_cart': idCart,
          'cart_name': cartName,
        },
        headers: ApiHeaders().addAdressHeader,
      );
      if (kDebugMode) {
        log(response.body);
        log({
          'id_cart': idCart,
          'cart_name': cartName,
        }.toString());
      }
      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log(e.toString());
      }
    }
    return authResponseModel;
  }

  Future<SaveCartListModel> saveCartList(
      {int? pageNumber, String? search}) async {
    /* -------------------------------------------------------------------------- */
    /*                                    TEST                                    */
    /* -------------------------------------------------------------------------- */
    String url;

    url = "${baseUrl}saved-cart-list&p=$pageNumber&n=20&search=$search";

    var headers = {
      'Authorization':
          "Bearer ${sharedPreferencesService.getString('loginToken')}",
      'Installation-Id': installationId,
      // 'Authorization': productionAuth,
    };
    var request = http.Request('GET', Uri.parse(url));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var result = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      if (kDebugMode) {
        log(result.toString());
      }
      saveCartListModel = SaveCartListModel.fromRawJson(result);
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    } else {
      if (kDebugMode) {
        log(response.reasonPhrase.toString());
      }
    }
    return saveCartListModel;
  }

  Future<SavedCartDetailModel> saveCartDetail(
    String idCart,
  ) async {
    var headers = {
      'Authorization':
          "Bearer ${sharedPreferencesService.getString('loginToken')}",
      'Content-Type': 'application/json',
      'Installation-Id': installationId,
      // 'Authorization': productionAuth,
    };
    var response = await http.get(
        headers: headers,
        Uri.parse('${baseUrl}saved-cart-detail&id_saved_cart=$idCart'));
    if (kDebugMode) {
      log(response.body.toString());
    }

    savedCartDetailModel = SavedCartDetailModel.fromRawJson(response.body);

    return savedCartDetailModel;
  }

  Future<GetCartModel> loadSaveCart(
    String idCart,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(baseUrl + loadSaveCartEndpoint),
        body: {
          'id_saved_cart': idCart,
        },
        headers: ApiHeaders().wishlistHeader,
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          log(response.body);
        }
        getCartModel = GetCartModel.fromJson(
          returnResponseJson(response),
        );

        sharedPreferencesService.removeString('cart_Id');
        sharedPreferencesService.setString(
            'cart_Id', getCartModel.data!.cartDetails!.idCart.toString());
        if (kDebugMode) {
          // sharedPreferencesService.reload();
          log("cart id in model is ${getCartModel.data!.cartDetails!.idCart}");
          log("cart id in prefs is ${sharedPreferencesService.getString('cart_Id').toString()}");
        }
      }
      getCartModel = GetCartModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log(e.toString());
      }
    }
    return getCartModel;
  }

  Future<AuthResponseModel> deleteSaveCart(
    String idCart,
  ) async {
    var headeers = {
      'Authorization':
          "Bearer ${sharedPreferencesService.getString('loginToken')}",
      'Content-Type': 'application/json',
      'Installation-Id': installationId,
      // 'Authorization': productionAuth,
    };
    try {
      var response = await http.post(
        Uri.parse(baseUrl + deleteSaveCartEndpoint + idCart),
        headers: headeers,
      );

      authResponseModel = AuthResponseModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      if (kDebugMode) {
        log("Delete CART Error: $e");
      }
    }
    return authResponseModel;
  }
}
