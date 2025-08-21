part of 'verify_otp_bloc.dart';

abstract class VerifyOtpState extends Equatable {}

class VerifyOtpInitial extends VerifyOtpState {
  @override
  List<Object> get props => [];
}

class VerifyLoading extends VerifyOtpState {
  @override
  List<Object> get props => [];
}

class VerifySuccess extends VerifyOtpState {
  LoginRepsonseModel loginRepsonseModel = LoginRepsonseModel();
  VerifySuccess(this.loginRepsonseModel);
  @override
  List<Object> get props => [loginRepsonseModel];
}

class VerifyOtpError extends VerifyOtpState {
  final String error;
  VerifyOtpError(this.error);
  @override
  List<Object> get props => [];
}
