import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/order_return_list_model.dart';
import 'package:ezkrt/Models/return_conversation_model.dart';
import 'package:ezkrt/Models/return_reason_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Api Services/Api Base/order_return_api.dart.dart';
import '../../Models/return_available_quantity_model.dart';
import '../../Models/return_order-details.dart';

part 'order_return_event.dart';
part 'order_return_state.dart';

class OrderReturnBloc extends Bloc<OrderReturnEvent, OrderReturnState> {
  final OrderReturnApi orderReturnApi = OrderReturnApi();
  OrderReturnBloc() : super(OrderReturnInitial()) {
    on<OrderReturnReasonEvent>((event, emit) async {
      emit(OrderReturnInitial());
      try {
        emit(OrderReturnLoading());
        var response =
            await orderReturnApi.getOrderReturnReason(event.orderDetails);
        if (response.status == 200) {
          emit(OrderReturnReasonSuccess(response));
        } else {
          emit(OrderReturnFailure(response.error.toString()));
        }
      } catch (e) {}
    });

    on<FetchAllReturnOrders>((event, emit) async {
      emit(OrderReturnLoading());
      var request = await orderReturnApi.getOrderReturnList(
          event.pageNumber, event.context,
          idOrder: event.idOrder,
          isFromHomeScreen: event.isFromDetailScreen,
          searchString: event.searchString);
      if (request.status == 200) {
        emit(OrderListSuccess(request));
      } else {
        log('Fetch all return order body${request.status}');
      }
    });
    on<FetchReturnOrderDetail>((event, emit) async {
      emit(OrderReturnLoading());
      var request = await orderReturnApi.getReturnOrderDetail(event.orderId!);
      if (request.status == 200) {
        emit(OrderReturnDetailsSuccess(request));
      } else {}
    });
    on<GetAvailableQuantity>((event, emit) async {
      emit(OrderReturnLoading());
      var request = await orderReturnApi.getReturnAvailableQuantity(
          event.orderId, event.requestType);
      if (request.status == 200) {
        emit(OrderReturnQuantitySuccess(request));
      } else {}
    });

    on<SendConversationMessageEvent>((event, emit) async {
      emit(OrderReturnLoading());
      var request = await orderReturnApi.sendConversationMessage(
          event.orderId!, event.message!, event.files!);
      if (request.status == 200) {
        emit(
          ConversationMessageSuccess(request),
        );
      } else {}
    });

    // on<OrderReturnListEvent>((event, emit) async {
    //   emit(OrderReturnInitial());
    //   try {
    //     var response = await _orderReturnApi.getOrderReturnList(
    //       '10',
    //     );
    //     if (response.status == 200 && response.error == false) {
    //       emit(OrderReturnSuccess());
    //     } else {
    //       emit(OrderReturnFailure());
    //     }
    //   } catch (e) {
    //     emit(OrderReturnFailure());
    //     log("Failedddddd$e");
    //   }
    // });
  }
}
