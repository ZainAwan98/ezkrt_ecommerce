// ignore_for_file: must_be_immutable

part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {}

class GetCartEvent extends CartEvent {
  final String cartId;
  
  BuildContext context;
  GetCartEvent(this.cartId, this.context);
  @override
  List<Object> get props => [];
}

class AddToCartEvent extends CartEvent {
  final Map<String, String> body;

  AddToCartEvent(this.body);
  @override
  List<Object> get props => [];
}

class RefreshCartEvent extends CartEvent {
  @override
  List<Object> get props => [];
}

class UpdateCartEvent extends CartEvent {
  final Map<String, String> body;
  UpdateCartEvent(this.body);
  @override
  List<Object> get props => [];
}

class SyncCartEvent extends CartEvent {
  Map<String, String> body;
  String tooken;
  BuildContext context;
  SyncCartEvent(this.body, this.tooken, this.context);
  @override
  List<Object> get props => [];
}

class DeleteFromCartEvent extends CartEvent {
  Map<String, String> body;
  DeleteFromCartEvent(this.body);
  @override
  List<Object> get props => [];
}

class GetPaymentListEvent extends CartEvent {
  String cartId;
  GetPaymentListEvent(this.cartId);
  @override
  List<Object> get props => [];
}

class GetDeliveryAddressListEvent extends CartEvent {
  String cartId;
  GetDeliveryAddressListEvent(this.cartId);
  @override
  List<Object> get props => [];
}

class RefreshStateEvent extends CartEvent {
  @override
  List<Object> get props => [];
}
