// ignore_for_file: must_be_immutable

part of 'deactivate_account_bloc.dart';

class DeactivateAccountState extends Equatable {
  const DeactivateAccountState();

  @override
  List<Object> get props => [];
}

class DeactivateAccountInitial extends DeactivateAccountState {}

class DeactivateAccountLoading extends DeactivateAccountState {
  const DeactivateAccountLoading();

  @override
  List<Object> get props => [];
}

class DeactivateAccountSuccess extends DeactivateAccountState {
  DeactivateAccountModel deactivateAccountModel;
  DeactivateAccountSuccess(this.deactivateAccountModel);

  @override
  List<Object> get props => [deactivateAccountModel];
}

class DeactivateAccountError extends DeactivateAccountState {
  String errorMessage;
  DeactivateAccountError(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
