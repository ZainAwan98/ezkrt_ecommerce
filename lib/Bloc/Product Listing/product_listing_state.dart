// ignore_for_file: must_be_immutable

part of 'product_listing_bloc.dart';

abstract class ProductListingState extends Equatable {}

class ProductListingInitial extends ProductListingState {
  @override
  List<Object> get props => [];
}

class ProductListingLoading extends ProductListingState {
  @override
  List<Object> get props => [];
}

class ProductListingSuccess extends ProductListingState {
  ProductListingModel productListingModel = ProductListingModel();
  ProductListingSuccess(this.productListingModel);

  @override
  List<Object> get props => [productListingModel];
}

class RandomListingSuccess extends ProductListingState {
  ProductListingModel productListingModel = ProductListingModel();
  List productlist = [];
  RandomListingSuccess(this.productListingModel, productlist);

  @override
  List<Object> get props => [productListingModel];
}

class ProductListingError extends ProductListingState {
  String error;
  ProductListingError(this.error);

  @override
  List<Object> get props => [error];
}
