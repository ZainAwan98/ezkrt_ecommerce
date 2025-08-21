part of 'product_detail_bloc.dart';

abstract class ProductDetailEvent extends Equatable {}

class GetProductDetail extends ProductDetailEvent {
  final String productID;
  final Map<String, String> body;

  GetProductDetail(this.productID, this.body);
  @override
  List<Object> get props => [productID];
}

// class GetAttributes extends ProductDetailEvent {
//   final String productID;
//   final AttributeKeys keys;
//   GetAttributes(this.productID, this.keys);
//   @override
//   List<Object> get props => [productID, keys];
// }
