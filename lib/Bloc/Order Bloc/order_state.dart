// ignore_for_file: must_be_immutable

part of 'order_bloc.dart';

abstract class OrderState extends Equatable {}

class OrderInitial extends OrderState {
  @override
  List<Object> get props => [];
}

class FetchAllOrderLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class FetchCancelRequestLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class FetchCancelRequestSuccess extends OrderState {
  FetchCancelRequestModel fetchCancelRequestModel = FetchCancelRequestModel();
  FetchCancelRequestSuccess(this.fetchCancelRequestModel);
  @override
  List<Object> get props => [fetchCancelRequestModel];
}

class FetchCancelRequestError extends OrderState {
  @override
  List<Object> get props => [];
}

class FetchAllOrdersSuccess extends OrderState {
  GetOrderModel getOrderModel = GetOrderModel();
  FetchAllOrdersSuccess(this.getOrderModel);
  @override
  List<Object> get props => [getOrderModel];
}

class OrderDetailSuccess extends OrderState {
  OrderDetailModel orderDetailModel = OrderDetailModel();
  OrderDetailSuccess(this.orderDetailModel);
  @override
  List<Object> get props => [orderDetailModel];
}

class FetchAllOrdersError extends OrderState {
  @override
  List<Object> get props => [];
}

class UpdateOrderStatusSuccess extends OrderState {
  UpdateOrderStatusModel updateOrderStatusModel;
  UpdateOrderStatusSuccess({required this.updateOrderStatusModel});
  @override
  List<Object> get props => [];
}

class CreateOrderLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class CreateOrderSuccess extends OrderState {
  OrderCreateModel orderCreateModel = OrderCreateModel();
  CreateOrderSuccess(this.orderCreateModel);
  @override
  List<Object> get props => [orderCreateModel];
}

class CreateOrderError extends OrderState {
  String error;
  CreateOrderError(this.error);
  @override
  List<Object> get props => [error];
}

class CancelOrderLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class CancelOrderSuccess extends OrderState {
  CancelOrderRequestModel cancelOrderRequestModel = CancelOrderRequestModel();
  CancelOrderSuccess(this.cancelOrderRequestModel);
  @override
  List<Object> get props => [cancelOrderRequestModel];
}

class CancelOrderError extends OrderState {
  String errorPhrase;
  CancelOrderError(this.errorPhrase);
  @override
  List<Object> get props => [];
}

class FetchAllCancelRequestsSuccess extends OrderState {
  ListAllCancelRequestModel allCancelRequests;
  FetchAllCancelRequestsSuccess(this.allCancelRequests);
  @override
  List<Object> get props => [allCancelRequests];
}

class FetchAllCancelRequestsError extends OrderState {
  @override
  List<Object> get props => [];
}

class ReOrderLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class ReOrderSuccess extends OrderState {
  ReOrderModel reOrderModel;
  ReOrderSuccess(this.reOrderModel);
  @override
  List<Object> get props => [reOrderModel];
}

class ReOrderFailure extends OrderState {
  ReOrderModel reOrderModel;
  ReOrderFailure(this.reOrderModel);
  @override
  List<Object> get props => [reOrderModel];
}

class BuyNowLoading extends OrderState {
  @override
  List<Object> get props => [];
}

class BuyNowSuccess extends OrderState {
  BuyNowModel buyNowModel;
  BuyNowSuccess(this.buyNowModel);
  @override
  List<Object> get props => [buyNowModel];
}

class BuyNowFailure extends OrderState {
  BuyNowModel buyNowModel;
  BuyNowFailure(this.buyNowModel);
  @override
  List<Object> get props => [buyNowModel];
}

class OrderConversationMessageLoading extends OrderState {
  OrderConversationMessageLoading();
  @override
  List<Object> get props => [];
}

class OrderConversationMessageSuccess extends OrderState {
  OrderConversationModel orderConversationModel;
  OrderConversationMessageSuccess(this.orderConversationModel);
  @override
  List<Object> get props => [];
}

class OrderConversationMessageFailure extends OrderState {
  OrderConversationModel orderConversationModel;
  OrderConversationMessageFailure(this.orderConversationModel);
  @override
  List<Object> get props => [orderConversationModel];
}
