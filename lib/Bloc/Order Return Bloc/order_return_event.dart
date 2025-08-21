// ignore_for_file: must_be_immutable

part of 'order_return_bloc.dart';

abstract class OrderReturnEvent extends Equatable {}

class OrderReturnRequestEvent extends OrderReturnEvent {
  @override
  List<Object> get props => [];
}

class OrderReturnTypeEvent extends OrderReturnEvent {
  final String orderId;
  final String orderDetails;
  OrderReturnTypeEvent(this.orderId, this.orderDetails);
  @override
  List<Object> get props => [];
}

class OrderConvoMessageEvent extends OrderReturnEvent {
  @override
  List<Object> get props => [];
}

class OrderReturnReasonEvent extends OrderReturnEvent {
  String orderDetails;
  BuildContext context;
  OrderReturnReasonEvent(this.orderDetails, this.context);

  @override
  List<Object> get props => [];
}

class FetchReturnOrderDetail extends OrderReturnEvent {
  String? orderId;
  FetchReturnOrderDetail(this.orderId);
  @override
  List<Object> get props => [];
}

class FetchAllReturnOrders extends OrderReturnEvent {
  int pageNumber;
  BuildContext context;
  bool? isFromDetailScreen;
  String? idOrder;
  String? searchString;
  FetchAllReturnOrders(this.pageNumber, this.context,
      {this.isFromDetailScreen, this.idOrder, this.searchString});
  @override
  List<Object> get props => [];
}

class OrderReturnListSuccess extends OrderReturnEvent {
  final OrderReturnListModel _orderReturnListModel = OrderReturnListModel();
  @override
  List<Object> get props => [_orderReturnListModel];
}

class SendConversationMessageEvent extends OrderReturnEvent {
  String? orderId;
  String? message;
  List<String>? files;
  SendConversationMessageEvent(this.orderId, this.message, this.files);
  @override
  List<Object> get props => [];
}

class GetAvailableQuantity extends OrderReturnEvent {
  String orderId;
  String requestType;
  GetAvailableQuantity(this.orderId, this.requestType);
  @override
  List<Object> get props => [];
}
