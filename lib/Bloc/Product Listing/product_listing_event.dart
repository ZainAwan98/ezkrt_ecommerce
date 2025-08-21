part of 'product_listing_bloc.dart';

abstract class ProductListingEvent extends Equatable {}

class GetProductListing extends ProductListingEvent {
  final Map<String, String> body;
  final String sortOrder;
  final String resultsPerPage;
  final int pageNo;
  GetProductListing(
      this.body, this.sortOrder, this.resultsPerPage, this.pageNo);

  @override
  List<Object> get props => [];
}

class GetRandomListing extends ProductListingEvent {
  final String method;
  final Map<String, String> body;

  GetRandomListing(
    this.method,
    this.body,
  );

  @override
  List<Object> get props => [];
}

class GetPaginationData extends ProductListingEvent {
  Map<String, String> body;
  final String categoryId;

  GetPaginationData(this.categoryId, this.body);

  @override
  List<Object> get props => [];
}
