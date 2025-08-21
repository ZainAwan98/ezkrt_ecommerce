// ignore_for_file: must_be_immutable

part of 'delete_account_bloc.dart';

class DeleteAccountState extends Equatable {
  const DeleteAccountState();

  @override
  List<Object> get props => [];
}

class DeleteAccountInitial extends DeleteAccountState {}

class DeleteAccountLoading extends DeleteAccountState {
  const DeleteAccountLoading();

  @override
  List<Object> get props => [];
}

class DeleteAccountSuccess extends DeleteAccountState {
  DeleteAccountModel deleteAccountModel;
  DeleteAccountSuccess(this.deleteAccountModel);

  @override
  List<Object> get props => [deleteAccountModel];
}

class DeleteAccountError extends DeleteAccountState {
  String errorMessage;
  DeleteAccountError(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}

class GetDeleteReasonsLoading extends DeleteAccountState {
  @override
  List<Object> get props => [];
}

class GetDeleteReasonsSuccess extends DeleteAccountState {
  AccountDeletionReasonsModel accountDeletionReasons;
  GetDeleteReasonsSuccess(this.accountDeletionReasons);
  @override
  List<Object> get props => [accountDeletionReasons];
}

class GetDeleteReasonsFailure extends DeleteAccountState {
  @override
  List<Object> get props => [];
}
