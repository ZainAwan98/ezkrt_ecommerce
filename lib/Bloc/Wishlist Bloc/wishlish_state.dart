// ignore_for_file: must_be_immutable

part of 'wishlish_bloc.dart';

abstract class WishlistState extends Equatable {}

class WishlistInitial extends WishlistState {
  @override
  List<Object> get props => [];
}

class WishlistLoading extends WishlistState {
  @override
  List<Object> get props => [];
}

class CreateWishlistSuccess extends WishlistState {
  CreateWishlistModel createWishlistModel = CreateWishlistModel();
  CreateWishlistSuccess(this.createWishlistModel);
  @override
  List<Object> get props => [createWishlistModel];
}

class GetWishlistSuccess extends WishlistState {
  GetWishlistModel getWishlistModel = GetWishlistModel();
  GetWishlistSuccess(this.getWishlistModel);
  @override
  List<Object> get props => [getWishlistModel];
}

class AddToWishlistSuccess extends WishlistState {
  AddToWishlistModel addToWishlistModel = AddToWishlistModel();
  AddToWishlistSuccess(this.addToWishlistModel);
  @override
  List<Object> get props => [addToWishlistModel];
}

class WishlistProductsSuccess extends WishlistState {
  WishlistProductsModel wishlistProductsModel = WishlistProductsModel();
  WishlistProductsSuccess(this.wishlistProductsModel);
  @override
  List<Object> get props => [wishlistProductsModel];
}

class DeleteWishlistSuccess extends WishlistState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  DeleteWishlistSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class DeleteWishlistProductSuccess extends WishlistState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  DeleteWishlistProductSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class WishlistError extends WishlistState {
  final String error;
  WishlistError(this.error);
  @override
  List<Object> get props => [error];
}

class RenameWishlistLoading extends WishlistState {
  RenameWishlistLoading();
  @override
  List<Object> get props => [];
}

class renameWishlistSuccess extends WishlistState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  renameWishlistSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class CartFromWishlistLoading extends WishlistState {
  @override
  List<Object> get props => [];
}

class CartFromWishlistSuccess extends WishlistState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  CartFromWishlistSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}
