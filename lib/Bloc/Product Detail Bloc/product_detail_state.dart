part of 'product_detail_bloc.dart';

abstract class ProductDetailState extends Equatable {}



class ProductDetailLoading extends ProductDetailState {
  @override
  List<Object> get props => [];
}

class ProductDetailSuccess extends ProductDetailState {
  ProductDetailModel productDetailModel = ProductDetailModel();
  ProductDetailSuccess(this.productDetailModel);
  @override
  List<Object> get props => [productDetailModel];
}

class ProductDetailError extends ProductDetailState {
  dynamic message;
  ProductDetailError(this.message);
  @override
  List<Object> get props => [message];
}

class ProductDetailNotFound extends ProductDetailState {
  dynamic message;
  ProductDetailNotFound(this.message);
  @override
  List<Object> get props => [message];
}
