part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {}

class NewLoginEvent extends LoginEvent {
  final String email;
  final String password;
  NewLoginEvent(this.email, this.password);
  @override
  List<Object> get props => [];
}

class GoogleLoginEvent extends LoginEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String accountId;
  final String type;
  GoogleLoginEvent(
      this.firstName, this.lastName, this.email, this.accountId, this.type);
  @override
  List<Object> get props => [];
}

class FacebookLoginEvent extends LoginEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String accountId;
  final String type;
  FacebookLoginEvent(
      this.firstName, this.lastName, this.email, this.accountId, this.type);
  @override
  List<Object> get props => [];
}
