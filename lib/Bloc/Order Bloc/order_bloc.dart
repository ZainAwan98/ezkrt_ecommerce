import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/order_api.dart';
import 'package:ezkrt/Models/all_cancel_requests_model.dart';
import 'package:ezkrt/Models/buy_now_model.dart';
import 'package:ezkrt/Models/cancel_order_request_model.dart';
import 'package:ezkrt/Models/get_order_model.dart';
import 'package:ezkrt/Models/order_detail_model.dart';
import 'package:ezkrt/Models/re_order_model.dart';
import 'package:flutter/material.dart';

import '../../Models/cancel_requests_model.dart';
import '../../Models/order_conversation_model.dart';
import '../../Models/order_create_model.dart';
import '../../Models/update_order_status_model.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderApi orderApi = OrderApi();
  OrderBloc() : super(OrderInitial()) {
    on<FetchAllOrders>((event, emit) async {
      emit(FetchAllOrderLoading());
      var request = await orderApi.getOrders(
          event.fromDate, event.toDate, event.pageNumber, event.context);
      if (request.status == 200) {
        emit(FetchAllOrdersSuccess(request));
      } else {
        emit(FetchAllOrdersError());
      }
    });

    on<OrderConversationMessageEvent>((event, emit) async {
      emit(OrderConversationMessageLoading());
      var request = await orderApi.sendOrderConversationMessage(
          event.orderId!, event.message!,
          files: event.files, productId: event.productId);
      if (request.status == 200) {
        emit(OrderConversationMessageSuccess(request));
      } else {
        emit(OrderConversationMessageFailure(request));
      }
    });

    on<FetchOrderDetail>((event, emit) async {
      emit(FetchAllOrderLoading());
      var request = await orderApi.getOrderDetail(event.orderId);
      if (request.status == 200) {
        emit(OrderDetailSuccess(request));
      } else {}
    });

    on<CreateOrder>((event, emit) async {
      emit(CreateOrderLoading());
      var request = await orderApi.createOrder(event.body, event.context);
      if (request.status == 200) {
        emit(CreateOrderSuccess(request));
      } else {
        emit(CreateOrderError(request.message.toString()));
      }
    });

    on<CancelOrderEvent>((event, emit) async {
      emit(CancelOrderLoading());
      var request = await orderApi.cancelOrderRequest(
          event.orderId,
          event.productId,
          event.productIdAtrribute,
          event.request,
          event.quantity,
          event.reason);
      if (request.status == 200) {
        emit(CancelOrderSuccess(request));
      } else {
        emit(CancelOrderError(request.message.toString()));
      }
    });

    on<FetchCancelRequestEvent>((event, emit) async {
      emit(FetchCancelRequestLoading());
      var request = await orderApi.fetchCancelRequest(
          event.idOrder!, event.idProduct, event.idProductAttribute);
      if (request.status == 200) {
        emit(FetchCancelRequestSuccess(request));
      } else {
        log("It issssssssssssss${request.status}");
        emit(FetchCancelRequestError());
      }
    });
    on<UpdateOrderStatusEvent>((event, emit) async {
      emit(FetchCancelRequestLoading());
      var request = await orderApi.orderStatusUpdate(event.StringId);
      log("update status update${request.status!}");
      log("update status body${request.status!}");
      if (request.status == 200) {
        emit(UpdateOrderStatusSuccess(updateOrderStatusModel: request));
      } else {
        log("update status update${request.status!}");
        emit(FetchCancelRequestError());
      }
    });

    on<FetchAllCancelOrderRequests>((event, emit) async {
      emit(OrderInitial());
      var request = await orderApi.getAllOrderCancelRequests(event.pageNuber,
          searchString: event.searchString);
      if (request.status == 200) {
        emit(FetchAllCancelRequestsSuccess(request));
      } else {}
    });
    on<ReOrderEvent>((event, emit) async {
      emit(ReOrderLoading());
      var request = await orderApi.reOrder(event.orderId);
      if (request.status == 200) {
        emit(ReOrderSuccess(request));
      } else {
        emit(ReOrderFailure(request));
      }
    });
    on<BuyNowEvent>((event, emit) async {
      emit(BuyNowLoading());
      var request = await orderApi.buyNow(event.data);
      if (request.status == 200) {
        emit(BuyNowSuccess(request));
      } else {
        emit(BuyNowFailure(request));
      }
    });
  }
}
