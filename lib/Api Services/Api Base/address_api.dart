/*
 * File: address_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:ezkrt/Models/address_list_model.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:http/http.dart' as http;

import '../../Models/auth_reponse_model.dart';
import '../Api Header/api_header.dart';
import '../api_urls.dart';

class AddressApi {
  AddressListModel addressListModel = AddressListModel();
  AuthResponseModel authResponseModel = AuthResponseModel();

  /* -------------------------------------------------------------------------- */
  /*                               GET ADDRESS API                              */
  /* -------------------------------------------------------------------------- */

  Future<AddressListModel> getAddressesList(context) async {
    try {
      var response = await http.get(Uri.parse(baseUrl + addressListEndpoint),
          headers: ApiHeaders().profileHeaders);

      AppLogs.applog("", response.body);

      addressListModel = AddressListModel.fromJson(
        ApiHeaders().returnloginResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("get Address Error:", "$e");
    }

    return addressListModel;
  }

/* -------------------------------------------------------------------------- */
/*                             DELETE ADDRESS API                             */
/* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> deleteAddresses(String id, context) async {
    var response = await http.delete(
        Uri.parse(baseUrl + dleteAddressEndpoint + id),
        headers: ApiHeaders().profileHeaders);

    AppLogs.applog("", response.body.toString());

    authResponseModel = AuthResponseModel.fromJson(
      ApiHeaders().returnloginResponseJson(response),
    );
    return authResponseModel;
  }

/* -------------------------------------------------------------------------- */
/*                             ADD NEW ADDRESS API                            */
/* -------------------------------------------------------------------------- */

  Future<AuthResponseModel> addNewAddress(
    Map<String, String> body,
  ) async {
    AppLogs.applog("", body.toString());

    try {
      var response = await http.post(
        Uri.parse(baseUrl + saveAddressEndpoint),
        headers: ApiHeaders().addAdressHeader,
        body: body,
      );

      AppLogs.applog("", response.body);

      authResponseModel = AuthResponseModel.fromJson(
        ApiHeaders().returnloginResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("this is address error", "$e");
    }

    return authResponseModel;
  }

/* -------------------------------------------------------------------------- */
/*                            ADRESS PHONE VERIFIED                           */
/* -------------------------------------------------------------------------- */

  addressPhoneVerified(
    Map<String, String> body,
  ) async {
    AppLogs.applog(body.toString(), "");

    try {
      var response = await http.post(
        Uri.parse(baseUrl + addressPhoneVerifiedEndpoint),
        headers: ApiHeaders().addAdressHeader,
        body: body,
      );

      AppLogs.applog("", response.body);

      authResponseModel = AuthResponseModel.fromJson(
        ApiHeaders().returnloginResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("this is address error:", e.toString());
    }

    return authResponseModel;
  }
}
