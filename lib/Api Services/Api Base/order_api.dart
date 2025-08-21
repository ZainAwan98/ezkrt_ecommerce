/*
 * File: order_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'dart:developer';

import 'package:ezkrt/Models/all_cancel_requests_model.dart';
import 'package:ezkrt/Models/buy_now_model.dart';
import 'package:ezkrt/Models/cancel_order_request_model.dart';
import 'package:ezkrt/Models/get_order_model.dart';
import 'package:ezkrt/Models/login_response_model.dart';
import 'package:ezkrt/Models/order_create_model.dart';
import 'package:ezkrt/Models/order_detail_model.dart';
import 'package:ezkrt/Models/re_order_model.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:http/http.dart' as http;

import '../../Models/cancel_requests_model.dart';
import '../../Models/order_conversation_model.dart';
import '../../Models/update_order_status_model.dart';
import '../../view/Widgets/expireSessionWidget.dart';
import '../Api Header/api_header.dart';
import '../Api Response/home_page_call.dart';
import '../api_urls.dart';

class OrderApi {
  GetOrderModel getOrderModel = GetOrderModel();
  OrderDetailModel orderDetailModel = OrderDetailModel();
  OrderCreateModel orderCreatModel = OrderCreateModel();
  UpdateOrderStatusModel updateOrderStatusModel = UpdateOrderStatusModel();
  //  orderDetailModel = OrderDetailModel();

  Future<OrderCreateModel> createOrder(
      Map<String, String> body, context) async {
    var response = await http.post(Uri.parse(baseUrl + createOrderEndpoint),
        headers: ApiHeaders().wishlistHeader, body: body);

    if (response.statusCode == 200) {
      AppLogs.applog(
          "THis i create order api response", response.body.toString());
      sharedPreferencesService.removeString('cart_Id');
      orderCreatModel = OrderCreateModel.fromJson(
          ApiHeaders().returnloginResponseJson(response));
    }

    return orderCreatModel;
  }

  Future<OrderConversationModel> sendOrderConversationMessage(
      String orderId, String message,
      {String? productId, List<String>? files}) async {
    OrderConversationModel? orderConversationModel;
    Map<String, String> data = {};
    try {
      if (productId != null) {
        data = {
          'id_order': orderId,
          'message': message,
          'id_product': productId
        };
      } else {
        data = {'id_order': orderId, 'message': message};
      }

      var request = http.MultipartRequest(
        "POST",
        Uri.parse(baseUrl + orderConversationRequestEndpoint),
      );

      request.fields.addAll(data);
      request.headers.addAll(ApiHeaders().profileHeaders);
      if (files != null && files.isNotEmpty) {
        for (var i = 0; i < files.length; i++) {
          String fileName = files[i].split('/').last;
          request.files.add(
            await http.MultipartFile.fromPath(
              'fileUpload',
              files[i],
              filename: fileName,
            ),
          );
        }
      }
      http.StreamedResponse response = await request.send();
      final result = await response.stream.bytesToString();

      AppLogs.applog("", result);

      orderConversationModel = OrderConversationModel.fromRawJson(result);
    } catch (e) {
      AppLogs.applog("Send Order conversation error", " $e");
    }
    return orderConversationModel!;
  }

  Future<GetOrderModel> getOrders(
      String fromDate, String toDate, int pageNumber, context) async {
    try {
      var response = await http.get(
          Uri.parse(baseUrl +
              orderListEndpoint +
              '&' +
              "from_date=$fromDate" +
              "&" +
              "to_date=$toDate" +
              "&" +
              "to_date=$toDate&p=$pageNumber&n=20"),
          headers: ApiHeaders().wishlistHeader);
      if (response.statusCode == 200) {
        getOrderModel = GetOrderModel.fromJson(
            ApiHeaders().returnloginResponseJson(response));
      } else {
        getOrderModel = GetOrderModel.fromJson(
            ApiHeaders().returnloginResponseJson(response));
      }
    } catch (e) {
      AppLogs.applog("Get order List Error:", " $e");
    }
    return getOrderModel;
  }

  Future<CancelOrderRequestModel> cancelOrderRequest(
      String orderId,
      String productId,
      String idProductAttribute,
      String requestType,
      String quantity,
      String reason) async {
    CancelOrderRequestModel cancelOrderRequestModel = CancelOrderRequestModel();

    var request = http.MultipartRequest(
        'POST', Uri.parse(baseUrl + cancelOrderRequestEndpoint + orderId));
    request.fields.addAll({
      'id_order': orderId,
      'id_product': productId,
      'id_product_attribute': idProductAttribute,
      'request': requestType,
      'quantity': quantity,
      'reason': reason,
    });

    request.headers.addAll(ApiHeaders().profileHeaders);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      final result = await response.stream.bytesToString();

      cancelOrderRequestModel = CancelOrderRequestModel.fromRawJson(result);
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    } else {
      AppLogs.print(response.reasonPhrase.toString());
    }
    return cancelOrderRequestModel;
  }

  Future deleteCancelOrderRequest(String idCancel) async {
    var headers = {
      'Authorization':
          'Bearer ${sharedPreferencesService.getString('loginToken')}',
      'Content-Type': 'application/json',
      'Installation-Id': 'ZI0iXglHkqt9j5Vc651a50752a76b',
      // 'Authorization': productionAuth,
    };
    var request = http.MultipartRequest(
        'POST', Uri.parse(baseUrl + deleteCancelOrderRequestEndpoint));
    request.fields.addAll({'id_cancel': idCancel});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      AppLogs.applog("deleteCancelOrderRequest body",
          await response.stream.bytesToString());
    } else {
      AppLogs.print(response.reasonPhrase.toString());
    }
  }

  Future<OrderDetailModel> getOrderDetail(String orderId) async {
    var response = await http.get(
        Uri.parse(baseUrl + getOrderEndpoint + orderId),
        headers: ApiHeaders().wishlistHeader);

    AppLogs.applog("getOrderDetail body", " ${response.body}");
    AppLogs.applog("", response.statusCode.toString());
    AppLogs.applog("", response.body.toString());

    orderDetailModel = OrderDetailModel.fromJson(returnResponseJson(response));
    return orderDetailModel;
  }

  /* -------------------------------------------------------------------------- */
  /*                                NEW ADDITION                                */
  /* -------------------------------------------------------------------------- */

  Future<FetchCancelRequestModel> fetchCancelRequest(
    String idOrder,
    String idProduct,
    String idProductAttribute,
  ) async {
    FetchCancelRequestModel fetchCancelRequestModel = FetchCancelRequestModel();
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(baseUrl + fetchCancelRequestEndpoint),
      );
      request.fields.addAll({
        'id_order': idOrder,
        'id_product': idProduct,
        'id_product_attribute': idProductAttribute,
      });

      request.headers.addAll(ApiHeaders().profileHeaders);
      log(ApiHeaders().profileHeaders.toString());
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final result = await response.stream.bytesToString();
        fetchCancelRequestModel = FetchCancelRequestModel.fromRawJson(result);

        AppLogs.applog("fetchCancelRequest body", " $result");
      } else {
        AppLogs.applog("Fetch Cancel request failed", response.reasonPhrase!);
      }
    } catch (e) {
      AppLogs.applog("", "Get order List Error: $e");
    }
    return fetchCancelRequestModel;
  }

  Future<UpdateOrderStatusModel> orderStatusUpdate(cartId) async {
    try {
      var request = await http.get(
          Uri.parse(baseUrl + orderStatusUpdateEndpoint + cartId),
          headers: ApiHeaders().profileHeaders);

      if (request.statusCode == 200) {
        AppLogs.applog("order Status Update body:", request.body);

        updateOrderStatusModel =
            UpdateOrderStatusModel.fromRawJson(request.body);
      } else {
        AppLogs.applog(
            "Update Status Orderrequest failed", request.reasonPhrase!);
      }
    } catch (e) {
      AppLogs.applog("Update Status Orderrequest failed:", " $e");
    }
    return updateOrderStatusModel;
  }

  Future<ListAllCancelRequestModel> getAllOrderCancelRequests(int pageNumber,
      {String? searchString}) async {
    ListAllCancelRequestModel? allCancelRequests;
    http.Response response;
    AppLogs.print(
        'This is the url you hitting:"$baseUrl$allOrderCancelRequestsEndpoint&p=$pageNumber&n=3&search=$searchString"');
    try {
      if (searchString != null) {
        response = await http.get(
          Uri.parse(
              "$baseUrl$allOrderCancelRequestsEndpoint&p=$pageNumber&n=3&search=$searchString"),
          headers: ApiHeaders().profileHeaders,
        );
      } else {
        response = await http.get(
          Uri.parse(
              "$baseUrl$allOrderCancelRequestsEndpoint&p=$pageNumber&n=3"),
          headers: ApiHeaders().profileHeaders,
        );
      }

      AppLogs.applog('getAllOrderCancelRequests body:', response.body);

      allCancelRequests =
          ListAllCancelRequestModel.fromJson(returnResponseJson(response));

      AppLogs.applog("", 'responce is null');
    } catch (e) {
      AppLogs.applog("erorr arrived:", '$e');
    }
    return allCancelRequests!;
  }

  Future<ReOrderModel> reOrder(String idOrder) async {
    ReOrderModel? reOrderModel;
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + reOrderRequestsEndpoint));
      request.fields.addAll({'id_order': idOrder});

      request.headers.addAll(ApiHeaders().addToCartHeaders);

      http.StreamedResponse response = await request.send();

      final result = await response.stream.bytesToString();

      AppLogs.applog("re order body", " $result");

      reOrderModel = ReOrderModel.fromRawJson(result);
      sharedPreferencesService.setString(
          'cart_Id', reOrderModel.data!.cartDetails!.idCart.toString());
    } catch (e) {
      AppLogs.applog("Reorder Model Error:", " $e");
    }
    return reOrderModel!;
  }

  Future<BuyNowModel> buyNow(Map<String, String> data) async {
    BuyNowModel? buyNowModel;
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse(baseUrl + buyNowRequestEndpoint),
      );
      request.fields.addAll(data);
      request.headers.addAll(ApiHeaders().addToCartHeaders);

      http.StreamedResponse response = await request.send();
      final result = await response.stream.bytesToString();

      AppLogs.applog("buyNow body:", result);

      buyNowModel = BuyNowModel.fromRawJson(result);
    } catch (e) {
      AppLogs.applog("Buy now api error:", " $e");
    }
    return buyNowModel!;
  }

  updateOrderComment(Map<String, String> data) async {
    LoginRepsonseModel? orderUpdateModel;
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse(baseUrl + updateOrderCommentEndpoint),
      );
      request.fields.addAll(data);
      request.headers.addAll(ApiHeaders().addToCartHeaders);

      http.StreamedResponse response = await request.send();

      final result = await response.stream.bytesToString();

      AppLogs.applog("update Order Comment body:", result);

      orderUpdateModel = LoginRepsonseModel.fromRawJson(result);
    } catch (e) {
      AppLogs.applog("Buy now api error:", " $e");
    }
    return orderUpdateModel!;
  }
}
