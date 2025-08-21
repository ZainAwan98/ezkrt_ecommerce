/*
 * File: cart_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:convert';

import 'package:ezkrt/Api%20Services/Api%20Header/cart_manager.dart';
import 'package:ezkrt/Models/add_to_cart_model.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/delivery_option_list_model.dart';
import 'package:ezkrt/Models/get_cart_model.dart';
import 'package:ezkrt/Models/payment_option_list_model.dart';
import 'package:ezkrt/Models/update_cart_model.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:http/http.dart' as http;

import '../../Models/sync_cart_model.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class CartApi {
  GetCartModel getCartModel = GetCartModel();
  UpdateCartModel updateCartModel = UpdateCartModel();
  AddToCartModel addToCartModel = AddToCartModel();
  AuthResponseModel authResponseModel = AuthResponseModel();
  SyncCartModel syncCartModel = SyncCartModel();
  CartManager cartManager = CartManager();
  PaymentOptionListModel paymentOptionListModel = PaymentOptionListModel();
  DeliveryOptionListModel deliveryOptionListModel = DeliveryOptionListModel();

/* -------------------------------------------------------------------------- */
/*                                  GET CART                                  */
/* -------------------------------------------------------------------------- */

  Future<GetCartModel> getCart(String cartId, context) async {
    try {
      var response = await http.get(
          Uri.parse(baseUrl + getCartEndpoint + cartId),
          headers: ApiHeaders().getCartApiHeaders);

      if (response.statusCode == 200) {
        getCartModel = GetCartModel.fromJson(
          ApiHeaders().returnloginResponseJson(response),
        );
      } else {
        AppLogs.applog("code",
            " ${response.statusCode} body: ${response.body} phrase: ${response.reasonPhrase} request:${response.request} token:${sharedPreferencesService.getString('loginToken')} and cart id:$cartId");

        getCartModel = GetCartModel.fromJson(
          ApiHeaders().returnloginResponseJson(response),
        );
      }
    } catch (e) {
      AppLogs.applog("Get cart Error", "$e");
    }
    return getCartModel;
  }

  Future<AddToCartModel> createcart(Map<String, String> body) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(baseUrl + addToCartEndpoint));
    request.fields.addAll(body);
    request.headers.addAll(ApiHeaders().addToCartHeaders);

    AppLogs.applog("", request.fields.toString());
    AppLogs.applog("", ApiHeaders().addToCartHeaders.toString());

    http.StreamedResponse response = await request.send();

    final result = await response.stream.bytesToString();

    AppLogs.applog("this is result of create cart api", result);

    if (response.statusCode == 200) {
      addToCartModel = AddToCartModel.fromRawJson(result);
      sharedPreferencesService.setString(
          "cart_Id", addToCartModel.data!.cartDetails!.idCart.toString());
    } else if (response.statusCode == 422) {
      addToCartModel = AddToCartModel.fromRawJson(result);

      AppLogs.applog("Add to Cart Error:", response.reasonPhrase!);
    } else {
      AppLogs.applog("", response.statusCode.toString());
    }

    return addToCartModel;
  }

/* -------------------------------------------------------------------------- */
/*                          GET PAYMENT OPTIONS LIST                          */
/* -------------------------------------------------------------------------- */

  Future<PaymentOptionListModel> getPaymentOptionsList(String cartId) async {
    try {
      var response = await http.get(
          Uri.parse(baseUrl + paymentOptionListEndpoint + cartId),
          headers: ApiHeaders().wishlistHeader);
      AppLogs.applog("Payment body is", response.body);
      paymentOptionListModel = PaymentOptionListModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("This is error of cart api:", e.toString());
    }
    return paymentOptionListModel;
  }

  /* -------------------------------------------------------------------------- */
  /*                         GET DELIEVERY OPTIONS LIST                         */
  /* -------------------------------------------------------------------------- */

  Future<DeliveryOptionListModel> getDeliveryOptionList(String cartId) async {
    // try {
    var response = await http.get(
        Uri.parse(baseUrl + delieveryOptionListEndpoint + cartId),
        headers: ApiHeaders().wishlistHeader);

    deliveryOptionListModel = DeliveryOptionListModel.fromJson(
      returnResponseJson(response),
    );
    // } catch (e) {
    //   AppLogs.applog("Weeoe:$e");
    // }
    return deliveryOptionListModel;
  }
  /* -------------------------------------------------------------------------- */
  /*                         UPDATE CART                                        */
  /* -------------------------------------------------------------------------- */

  Future<UpdateCartModel> updateCart(Map<String, String> body) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(baseUrl + updateCartEndpoint));
    request.fields.addAll(body);

    request.headers.addAll(ApiHeaders().profileHeaders);

    http.StreamedResponse response = await request.send();

    final result = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      sharedPreferencesService.setString('cartUpdated', 'true');
      updateCartModel = UpdateCartModel.fromRawJson(result);
    } else if (response.statusCode == 422) {
      updateCartModel = UpdateCartModel.fromRawJson(result);

      AppLogs.applog("Error code 422 in update cart:", " ${response.request} ");
      AppLogs.applog("login token empty:",
          " ${sharedPreferencesService.getString('loginToken').isEmpty} ");
      AppLogs.applog("Error code 422 in update cart body is:", " $body ");

      // updateCartModel = UpdateCartModel.fromRawJson(result);
    } else {
      AppLogs.applog("", response.statusCode.toString());
    }

    return updateCartModel;
  }
  /* -------------------------------------------------------------------------- */
  /*                         SYNC CART                                          */
  /* -------------------------------------------------------------------------- */

  Future<SyncCartModel> syncCart(
      Map<String, String> body, String tooken, context) async {
    var response = await http.post(Uri.parse(baseUrl + syncCartEndpoint),
        headers: {
          'Authorization': "Bearer $tooken",
          // 'authorization': basicAuth,
          'Installation-Id':
              sharedPreferencesService.getString('installationId'),
        },
        body: body);

    if (response.statusCode == 200) {
      sharedPreferencesService.removeString('cart_Id');
      syncCartModel = SyncCartModel.fromJson(
          ApiHeaders().returnloginResponseJson(response));

      AppLogs.applog("", response.request.toString());

      // AppLogs.applog(response.body);
    } else {}

    return syncCartModel;
  }

  /* -------------------------------------------------------------------------- */
  /*                              DELETE FROM CART                              */
  /* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> deleteFromCart(Map<String, String> body) async {
    try {
      AppLogs.applog("", body.toString());

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(baseUrl + deleteCartEndpoint),
      );
      request.fields.addAll(body);
      request.headers.addAll(ApiHeaders().addToCartHeaders);

      AppLogs.applog("", request.headers.toString());

      http.StreamedResponse response = await request.send();
      if (response.statusCode == 200) {
        final result = await response.stream.bytesToString();
        sharedPreferencesService.setString('cartUpdated', 'true');
        AppLogs.applog("", result);
        authResponseModel = AuthResponseModel.fromJson(jsonDecode(result));
      }
    } catch (e) {
      AppLogs.applog("remove from Cart Error", " $e");
    }
    return authResponseModel;
  }
}
