// ignore_for_file: must_be_immutable

part of 'contact_bloc.dart';

abstract class ContactState extends Equatable {}

class ContactInitial extends ContactState {
  @override
  List<Object> get props => [];
}

class ContactLoading extends ContactState {
  @override
  List<Object> get props => [];
}

class ContactSuccess extends ContactState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  ContactSuccess(this.authResponseModel);
  @override
  List<Object> get props => [];
}

class ContactError extends ContactState {
  final String error;
  ContactError(this.error);
  @override
  List<Object> get props => [];
}
