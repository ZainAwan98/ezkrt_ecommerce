// ignore_for_file: must_be_immutable

part of 'order_return_bloc.dart';

abstract class OrderReturnState extends Equatable {}

class OrderReturnInitial extends OrderReturnState {
  @override
  List<Object> get props => [];
}

class OrderReturnLoading extends OrderReturnState {
  @override
  List<Object> get props => [];
}

class OrderReturnReasonSuccess extends OrderReturnState {
  ReturnReasonModel reasonReasonModel = ReturnReasonModel();
  OrderReturnReasonSuccess(this.reasonReasonModel);
  @override
  List<Object> get props => [reasonReasonModel];
}

class OrderReturnFailure extends OrderReturnState {
  String error;
  OrderReturnFailure(this.error);
  @override
  List<Object> get props => [error];
}

class OrderListSuccess extends OrderReturnState {
  OrderReturnListModel orderReturnListModel = OrderReturnListModel();
  OrderListSuccess(this.orderReturnListModel);
  @override
  List<Object> get props => [orderReturnListModel];
}

class OrderListError extends OrderReturnState {
  @override
  List<Object> get props => [];
}

class OrderReturnDetailsSuccess extends OrderReturnState {
  OrderReturnDetailsModel orderReturnDetailsModel = OrderReturnDetailsModel();
  OrderReturnDetailsSuccess(this.orderReturnDetailsModel);
  @override
  List<Object> get props => [orderReturnDetailsModel];
}

class OrderReturnQuantitySuccess extends OrderReturnState {
  ReturnAvailableQuantityModel returnAvailableQuantityModel =
      ReturnAvailableQuantityModel();
  OrderReturnQuantitySuccess(this.returnAvailableQuantityModel);
  @override
  List<Object> get props => [returnAvailableQuantityModel];
}

class ConversationMessageLoading extends OrderReturnState {
  ConversationMessageLoading();
  @override
  List<Object> get props => [];
}

class ConversationMessageSuccess extends OrderReturnState {
  ReturnConversationModel returnConversationModel = ReturnConversationModel();
  ConversationMessageSuccess(returnConversationModel);
  @override
  List<Object> get props => [returnConversationModel];
}

class ConversationMessageError extends OrderReturnState {
  ConversationMessageError();
  @override
  List<Object> get props => [];
}
