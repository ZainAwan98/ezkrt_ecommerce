// ignore_for_file: must_be_immutable

part of 'order_bloc.dart';

abstract class OrderEvent extends Equatable {}

class FetchAllOrders extends OrderEvent {
  String fromDate;
  String toDate;
  int pageNumber;
  BuildContext context;
  FetchAllOrders(this.fromDate, this.toDate, this.pageNumber, this.context);
  @override
  List<Object> get props => [];
}

class FetchOrderDetail extends OrderEvent {
  final String orderId;
  FetchOrderDetail(this.orderId);
  @override
  List<Object> get props => [];
}

class OrderConversationMessageEvent extends OrderEvent {
  String? orderId;
  String? message;
  String? productId;
  List<String>? files;
  OrderConversationMessageEvent(this.orderId, this.message,
      {this.productId, this.files});
  @override
  List<Object> get props => [];
}

class CreateOrder extends OrderEvent {
  Map<String, String> body;
  BuildContext context;
  CreateOrder(this.body, this.context);
  @override
  List<Object> get props => [];
}

class CancelOrderEvent extends OrderEvent {
  String orderId;
  String productId;
  String productIdAtrribute;
  String request;
  String quantity;
  String reason;
  CancelOrderEvent(
      {required this.orderId,
      required this.productIdAtrribute,
      required this.productId,
      required this.quantity,
      required this.reason,
      required this.request});
  @override
  List<Object> get props => [];
}

class FetchCancelRequestEvent extends OrderEvent {
  String? idOrder;
  String idProduct;
  String idProductAttribute;
  FetchCancelRequestEvent(
      this.idOrder, this.idProduct, this.idProductAttribute);
  @override
  List<Object> get props => [];
}

class UpdateOrderStatusEvent extends OrderEvent {
  final StringId;
  UpdateOrderStatusEvent(this.StringId);
  @override
  List<Object?> get props => [];
}

class FetchAllCancelOrderRequests extends OrderEvent {
  int pageNuber;
  String? searchString;
  FetchAllCancelOrderRequests(this.pageNuber, {this.searchString});
  @override
  List<Object> get props => [];
}

class ReOrderEvent extends OrderEvent {
  String orderId;
  ReOrderEvent(this.orderId);
  @override
  List<Object> get props => [];
}

class BuyNowEvent extends OrderEvent {
  Map<String, String> data;
  BuyNowEvent(this.data);
  @override
  List<Object> get props => [];
}
