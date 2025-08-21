/*
 * File: Order_return_api.dart.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Response/home_page_call.dart';
import 'package:ezkrt/Models/order_return_list_model.dart';
import 'package:ezkrt/Models/return_conversation_model.dart';
import 'package:ezkrt/Models/return_reason_model.dart';
import 'package:http/http.dart' as http;

import '../../Models/return_available_quantity_model.dart';
import '../../Models/return_order-details.dart';
import '../../Utils/app_logs.dart';
import '../../view/Widgets/expireSessionWidget.dart';
import '../Api Header/api_header.dart';
import '../api_urls.dart';

class OrderReturnApi {
  Future<ReturnReasonModel> getOrderReturnReason(String orderDetails) async {
    ReturnReasonModel returnReasonModel = ReturnReasonModel();
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + returnReasonsEndpoint));
      request.fields
          .addAll({'id_return_type': '1', 'id_order_detail': orderDetails});

      request.headers.addAll(ApiHeaders().profileHeaders);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final result = await response.stream.bytesToString();
        log("These are resonssss $result");
        returnReasonModel = ReturnReasonModel.fromRawJson(result);
      } else if (response.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        log("not 200${response.reasonPhrase}");
      }
    } catch (e) {
      log('$e');
    }
    return returnReasonModel;
  }

  Future<OrderReturnDetailsModel> getReturnOrderDetail(String orderId) async {
    OrderReturnDetailsModel orderReturnDetailsModel = OrderReturnDetailsModel();
    try {
      var response = await http.get(
          Uri.parse(baseUrl + returnOrderDetailEndpoint + orderId),
          headers: ApiHeaders().profileHeaders);

      if (response.statusCode == 200) {
        log(response.body);
        orderReturnDetailsModel = OrderReturnDetailsModel.fromJson(
          returnResponseJson(response),
        );
      } else if (response.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        log("not 200${response.reasonPhrase}");
      }
    } catch (e) {
      log('$e');
    }
    return orderReturnDetailsModel;
  }

  Future<ReturnAvailableQuantityModel> getReturnAvailableQuantity(
      String orderId, String requestType) async {
    ReturnAvailableQuantityModel returnAvailableQuantityModel =
        ReturnAvailableQuantityModel();
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + returnAvailableQuantityEndpoint));
      request.fields
          .addAll({'id_order_detail': orderId, 'request_type': requestType});

      request.headers.addAll(ApiHeaders().profileHeaders);

      http.StreamedResponse response = await request.send();
      final result = await response.stream.bytesToString();
      returnAvailableQuantityModel =
          ReturnAvailableQuantityModel.fromRawJson(result);
    } catch (e) {
      log('$e');
    }
    return returnAvailableQuantityModel;
  }

  Future<ReturnConversationModel> sendConversationMessage(
      String orderId, String message, List<String> files) async {
    ReturnConversationModel returnConversationModel = ReturnConversationModel();
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + sendConversationMessageEndpoint));
      request.fields.addAll({'id_rma_request': orderId, 'message': message});

      request.headers.addAll(ApiHeaders().profileHeaders);
      if (files.isNotEmpty) {
        for (var i = 0; i < files.length; i++) {
          String fileName = files[i].split('/').last;
          request.files.add(await http.MultipartFile.fromPath(
            'fileUpload',
            files[i],
            filename: fileName,
          ));
        }
      }
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final result = await response.stream.bytesToString();

        returnConversationModel = ReturnConversationModel.fromRawJson(result);
      } else {
        log("not 200${response.reasonPhrase}");
      }
    } catch (e) {
      log('$e');
    }
    return returnConversationModel;
  }

  Future<OrderReturnListModel> getOrderReturnList(int pageNumber, context,
      {bool? isFromHomeScreen, String? idOrder, String? searchString}) async {
    OrderReturnListModel orderReturnListModel = OrderReturnListModel();
    try {
      http.Response response;
      // print(baseUrl + orderReturnListEndpoint);
      if (isFromHomeScreen == true) {
        response = await http.get(
            Uri.parse(
                "$baseUrl$returnRequestsListEndpoint&id_order=$idOrder&p=$pageNumber&n=20"),
            headers: ApiHeaders().profileHeaders);
      } else {
        if (searchString != null) {
          response = await http.get(
              Uri.parse(
                  "$baseUrl$returnRequestsListEndpoint&p=$pageNumber&n=20&search=$searchString"),
              headers: ApiHeaders().profileHeaders);
        } else {
          response = await http.get(
              Uri.parse(
                  "$baseUrl$returnRequestsListEndpoint&p=$pageNumber&n=20"),
              headers: ApiHeaders().profileHeaders);
        }
      }

      AppLogs.debugPrint(
          "This is order return list${response.body.toString()}");
      orderReturnListModel = OrderReturnListModel.fromJson(
          ApiHeaders().returnloginResponseJson(response));
    } catch (e) {}
    return orderReturnListModel;
  }
}
