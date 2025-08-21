part of 'product_smart_search_bloc.dart';

abstract class ProductSmartSearchEvent extends Equatable {}

class ProductSearchEvent extends ProductSmartSearchEvent {
  final String s;
  final String id_lang;
  final String id_category;
  final String resultsPerPage;

  ProductSearchEvent(
      {required this.s,
      required this.id_lang,
      required this.id_category,
      required this.resultsPerPage});
  @override
  List<Object> get props => [];
}
