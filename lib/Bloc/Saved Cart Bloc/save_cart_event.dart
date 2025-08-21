part of 'save_cart_bloc.dart';

abstract class SaveCartEvent extends Equatable {}

class SaveCartDataEvent extends SaveCartEvent {
  final String idCart;
  final String cartName;
  SaveCartDataEvent(this.idCart, this.cartName);
  @override
  List<Object> get props => [];
}

class GetSaveCartListEvent extends SaveCartEvent {
  int? pageNumber;
  String? search;
  GetSaveCartListEvent({this.pageNumber, this.search});
  @override
  List<Object> get props => [];
}

class GetSaveCartDetailEvent extends SaveCartEvent {
  final String idCart;

  GetSaveCartDetailEvent(
    this.idCart,
  );
  @override
  List<Object> get props => [];
}

class LoadSaveCartEvent extends SaveCartEvent {
  final String idsaveCart;

  LoadSaveCartEvent(
    this.idsaveCart,
  );
  @override
  List<Object> get props => [];
}

class DeleteSaveCartEvent extends SaveCartEvent {
  final String idsaveCart;

  DeleteSaveCartEvent(
    this.idsaveCart,
  );
  @override
  List<Object> get props => [];
}
