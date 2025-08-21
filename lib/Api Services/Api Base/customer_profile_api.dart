/*
 * File: customer_profile_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'dart:convert';

import 'package:ezkrt/Models/customer_profile_model.dart';
import 'package:ezkrt/Models/discount_list_model.dart';
import 'package:http/http.dart' as http;

import '../../Utils/app_logs.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class CustomerProfileApi {
  CustomerProfileModel customerProfileModel = CustomerProfileModel();
  DiscountListModel discountListModel = DiscountListModel();
  Future<CustomerProfileModel> getCustomerDetails(context) async {
    try {
      var response = await http.get(Uri.parse(baseUrl + getProfileEndpoint),
          headers: ApiHeaders().getCustomerDetailHeaders);

      AppLogs.applog("", response.body.toString());

      customerProfileModel = CustomerProfileModel.fromJson(
        ApiHeaders().returnloginResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("Customer Profile Error:", " ${e.toString()}");
    }
    return customerProfileModel;
  }

  Future<CustomerProfileModel> updateCustomerDetails(body) async {
    try {
      var response = await http.post(Uri.parse(baseUrl + updateProfileEndpoint),
          headers: {
            'Authorization':
                "Bearer ${sharedPreferencesService.getString('loginToken')}",
            // 'Authorization': productionAuth,
            'Installation-Id':
                sharedPreferencesService.getString('installationId')
          },
          body: body);

      AppLogs.applog("", body.toString());
      AppLogs.applog("headers are :", "${ApiHeaders().addAdressHeader}");
      AppLogs.applog(
          "This is update customer api response:", " ${response.body}");

      customerProfileModel = CustomerProfileModel.fromJson(
        returnResponseJson(response),
      );
    } catch (e) {
      AppLogs.applog("", e.toString());
    }
    return customerProfileModel;
  }

  Future<DiscountListModel> getdiscountList() async {
    try {
      var response = await http.get(
        Uri.parse(baseUrl + discountListEndpoint),
        headers: ApiHeaders().addAdressHeader,
      );
      discountListModel = DiscountListModel.fromJson(
        jsonDecode(response.body),
      );
    } catch (e) {
      AppLogs.applog("", e.toString());
    }
    return discountListModel;
  }

  getCreditSlip() async {
    try {
      var response = await http.get(
        Uri.parse(baseUrl + creditSlipEndpoint),
        headers: ApiHeaders().addAdressHeader,
      );

      AppLogs.applog("", response.body);
    } catch (e) {
      AppLogs.applog("", e.toString());
    }
  }

  getCreditSlipPdf() async {
    try {
      var response = await http.get(
        Uri.parse(baseUrl + creditSlipPdfEndpoint),
        headers: ApiHeaders().addAdressHeader,
      );

      AppLogs.applog("", response.statusCode.toString());

      AppLogs.applog("", response.body.toString());
    } catch (e) {
      AppLogs.applog("", e.toString());
    }
  }
}
