part of 'wishlish_bloc.dart';

abstract class WishlishEvent extends Equatable {}

class CreateWishlist extends WishlishEvent {
  final String name;
  CreateWishlist(this.name);
  @override
  List<Object> get props => [name];
}

class GetWishList extends WishlishEvent {
  int? pageNumber;
  String? productId;
  GetWishList({this.pageNumber, this.productId = ''});
  @override
  List<Object> get props => [];
}

class AddToWishList extends WishlishEvent {
  final Map<String, String> body;

  AddToWishList(this.body);
  @override
  List<Object> get props => [];
}

class DeleteWishList extends WishlishEvent {
  final String idWishlist;
  DeleteWishList(this.idWishlist);

  @override
  List<Object> get props => [];
}

class GetWishListProducts extends WishlishEvent {
  final String wishlistId;
  GetWishListProducts(this.wishlistId);
  @override
  List<Object> get props => [wishlistId];
}

class DeleteProductFromWishList extends WishlishEvent {
  final Map<String, String> body;

  DeleteProductFromWishList(this.body);
  @override
  List<Object> get props => [];
}

class RenameWishList extends WishlishEvent {
  final Map<String, String> body;

  RenameWishList(this.body);
  @override
  List<Object> get props => [];
}

class CartFromWishlist extends WishlishEvent {
  final Map<String, String> body;
  final String endPoint;

  CartFromWishlist(this.body, this.endPoint);
  @override
  List<Object> get props => [];
}
