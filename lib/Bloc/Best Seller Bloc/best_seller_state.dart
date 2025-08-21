part of 'best_seller_bloc.dart';

abstract class BestSellerState extends Equatable {}

class BestSellerInitial extends BestSellerState {
  @override
  List<Object> get props => [];
}

class BestSellerLoading extends BestSellerState {
  @override
  List<Object> get props => [];
}

class BestSellerSuccess extends BestSellerState {
  BestSellerResponseModel bestSellerResponseModel = BestSellerResponseModel();

  BestSellerSuccess(this.bestSellerResponseModel);
  @override
  List<Object> get props => [];
}

class BestSellerError extends BestSellerState {
  @override
  List<Object> get props => [];
}
