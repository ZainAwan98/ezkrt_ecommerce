// ignore_for_file: must_be_immutable

part of 'addresses_bloc.dart';

abstract class AddressesBlocState extends Equatable {}

class AddressesBlocInitial extends AddressesBlocState {
  @override
  List<Object> get props => [];
}

class AddressesBlocLoading extends AddressesBlocState {
  @override
  List<Object> get props => [];
}

class AddressesBlocSuccess extends AddressesBlocState {
  AddressListModel addressListModel = AddressListModel();
  AddressesBlocSuccess(this.addressListModel);
  @override
  List<Object> get props => [];
}

@immutable
class DeleteAddressSuccess extends AddressesBlocState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  DeleteAddressSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class NewAddressesBlocSuccess extends AddressesBlocState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  NewAddressesBlocSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class AddressesBlocError extends AddressesBlocState {
  final String error;
  AddressesBlocError({required this.error});
  @override
  List<Object> get props => [error];
}
