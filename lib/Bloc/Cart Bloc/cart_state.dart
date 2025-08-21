// ignore_for_file: must_be_immutable

part of 'cart_bloc.dart';

abstract class CartState extends Equatable {}

class CartInitial extends CartState {
  @override
  List<Object> get props => [];
}

class CartLoading extends CartState {
  @override
  List<Object> get props => [];
}

class CartError extends CartState {
  final String error;
  CartError(this.error);
  @override
  List<Object> get props => [];
}

class GetCartSuccess extends CartState {
  GetCartModel getCartModel;
  GetCartSuccess(this.getCartModel);
  @override
  List<Object> get props => [];
}

class AddToCartSuccess extends CartState {
  AddToCartModel addToCartModel = AddToCartModel();
  AddToCartSuccess(this.addToCartModel);
  @override
  List<Object> get props => [];
}

class UpdateCartLoading extends CartState {
  @override
  List<Object> get props => [];
}

class UpdateCartSuccess extends CartState {
  UpdateCartModel updateCartModel = UpdateCartModel();
  UpdateCartSuccess(this.updateCartModel);
  @override
  List<Object> get props => [];
}

class SyncCartSuccess extends CartState {
  SyncCartModel syncCartModel = SyncCartModel();
  SyncCartSuccess(this.syncCartModel);
  @override
  List<Object> get props => [];
}

class DeleteFromCartSuccess extends CartState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  DeleteFromCartSuccess(this.authResponseModel);
  @override
  List<Object> get props => [];
}

class GetPaymentListLoading extends CartState {
  @override
  List<Object> get props => [];
}

class GetPaymentListSuccess extends CartState {
  PaymentOptionListModel paymentOptionListModel = PaymentOptionListModel();
  GetPaymentListSuccess(this.paymentOptionListModel);
  @override
  List<Object> get props => [];
}

class DelieveryAddressLoading extends CartState {
  @override
  List<Object> get props => [];
}

class DelieveryAddressSuccess extends CartState {
  DeliveryOptionListModel deliveryOptionListModel = DeliveryOptionListModel();
  DelieveryAddressSuccess(this.deliveryOptionListModel);
  @override
  List<Object> get props => [];
}

class UpdateCartError extends CartState {
  String error;
  UpdateCartError(this.error);
  @override
  List<Object> get props => [error];
}
