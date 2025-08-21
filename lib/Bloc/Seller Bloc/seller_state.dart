import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/seller_model.dart';

abstract class SellerState extends Equatable {}

class SellerInitial extends SellerState {
  @override
  List<Object> get props => [];
}

class SellerLoading extends SellerState {
  @override
  List<Object> get props => [];
}

class SellerSuccess extends SellerState {
  SellerModel sellerModel = SellerModel();
  SellerSuccess(this.sellerModel);
  @override
  List<Object> get props => [sellerModel];
}

class SellerError extends SellerState {
  final String error;
  SellerError(this.error);
  @override
  List<Object> get props => [];
}
