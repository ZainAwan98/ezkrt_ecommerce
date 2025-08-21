part of 'product_smart_search_bloc.dart';

abstract class ProductSmartSearchState extends Equatable {}

class ProductSmartSearchInitial extends ProductSmartSearchState {
  @override
  List<Object> get props => [];
}

class ProductSmartSearchLoading extends ProductSmartSearchState {
  @override
  List<Object> get props => [];
}

class ProductSmartSearchSuccess extends ProductSmartSearchState {
  ProductSmartSearchModel productSmartSearchModel = ProductSmartSearchModel();
  ProductSmartSearchSuccess(this.productSmartSearchModel);
  @override
  List<Object> get props => [productSmartSearchModel];
}

class ProductSmartSearchError extends ProductSmartSearchState {
  ProductSmartSearchError(this.error);
  final String error;
  @override
  List<Object> get props => [error];
}
