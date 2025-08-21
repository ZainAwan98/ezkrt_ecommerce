/*
 * File: coupon_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Models/add_discount_response_model.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:http/http.dart' as http;

import '../../Models/voucher_list_model.dart';
import '../../view/Widgets/expireSessionWidget.dart';
import '../api_urls.dart';

class CouponApi {
  AddDiscountResponseModel addDiscountResponseModel =
      AddDiscountResponseModel();
  VoucherListModel voucherListModel = VoucherListModel();
  AuthResponseModel authResponseModel = AuthResponseModel();
  Future<AddDiscountResponseModel> applyCoupon(Map<String, String> body) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(baseUrl + addDiscountEndpoint));
    request.fields.addAll(body);

    request.headers.addAll(ApiHeaders().addToCartHeaders);

    http.StreamedResponse response = await request.send();
    if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    }
    final result = await response.stream.bytesToString();

    addDiscountResponseModel = AddDiscountResponseModel.fromRawJson(result);

    return addDiscountResponseModel;
  }

  Future<AuthResponseModel> removeCoupon(Map<String, String> body) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(baseUrl + removeDiscountEndpoint),
    );
    request.fields.addAll(body);

    request.headers.addAll(ApiHeaders().addToCartHeaders);

    http.StreamedResponse response = await request.send();

    final result = await response.stream.bytesToString();
    if (response.statusCode == 200) {
      authResponseModel = AuthResponseModel.fromRawJson(result);
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    } else {
      authResponseModel = AuthResponseModel.fromRawJson(result);
    }

    return authResponseModel;
  }

  Future<VoucherListModel> voucherList() async {
    var request = await http.get(Uri.parse(baseUrl + VoucherDiscountEndpoint),
        headers: ApiHeaders().profileHeaders);

    if (request.statusCode == 200) {
      voucherListModel = VoucherListModel.fromRawJson(request.body);
    } else if (request.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    }
    return voucherListModel;
  }
}
