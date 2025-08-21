// ignore_for_file: must_be_immutable

part of 'save_cart_bloc.dart';

abstract class SaveCartState extends Equatable {}

class SaveCartInitial extends SaveCartState {
  @override
  List<Object> get props => [];
}

class SaveCartLoading extends SaveCartState {
  @override
  List<Object> get props => [];
}

class SaveCartSuccess extends SaveCartState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  SaveCartSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class SaveCartListSuccess extends SaveCartState {
  SaveCartListModel saveCartListModel = SaveCartListModel();
  SaveCartListSuccess(this.saveCartListModel);
  @override
  List<Object> get props => [saveCartListModel];
}

class SaveCartSearchSuccess extends SaveCartState {
  SaveCartListModel saveCartListModel = SaveCartListModel();
  SaveCartSearchSuccess(this.saveCartListModel);
  @override
  List<Object> get props => [saveCartListModel];
}

class SaveCartDetailSuccess extends SaveCartState {
  SavedCartDetailModel savedCartDetailModel = SavedCartDetailModel();
  SaveCartDetailSuccess(this.savedCartDetailModel);
  @override
  List<Object> get props => [savedCartDetailModel];
}

class SaveCartDeleteSuccess extends SaveCartState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  SaveCartDeleteSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class SaveCartDeleteError extends SaveCartState {
  final String error;
  SaveCartDeleteError(this.error);
  @override
  List<Object> get props => [error];
}

class LoadSaveCartLoading extends SaveCartState {
  @override
  List<Object> get props => [];
}

class LoadSaveCartSuccess extends SaveCartState {
  GetCartModel getCartModel = GetCartModel();
  LoadSaveCartSuccess(this.getCartModel);
  @override
  List<Object> get props => [getCartModel];
}

class SaveCartError extends SaveCartState {
  final String error;
  SaveCartError(this.error);
  @override
  List<Object> get props => [];
}

class LoadSaveCartError extends SaveCartState {
  final String error;
  LoadSaveCartError(this.error);
  @override
  List<Object> get props => [];
}
