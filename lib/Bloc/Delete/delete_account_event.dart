part of 'delete_account_bloc.dart';

abstract class DeleteEvent extends Equatable {}

class DeleteAccountEvent extends DeleteEvent {
  String reason;
  DeleteAccountEvent(this.reason);

  @override
  List<Object> get props => [];
}

class DeleteAccount extends DeleteEvent {
  DeleteAccount();
  @override
  List<Object> get props => [];
}

class GetDeleteReasonsEvent extends DeleteEvent {
  GetDeleteReasonsEvent();
  @override
  List<Object> get props => [];
}
