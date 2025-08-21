part of 'login_bloc.dart';

abstract class LoginState extends Equatable {}

class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginLoading extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginSuccess extends LoginState {
  LoginRepsonseModel loginRepsonseModel;
  LoginSuccess(this.loginRepsonseModel);
  @override
  List<Object> get props => [loginRepsonseModel];
}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
  @override
  List<Object> get props => [];
}
