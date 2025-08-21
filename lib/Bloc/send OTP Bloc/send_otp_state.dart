part of 'send_otp_bloc.dart';

abstract class SendOtpState extends Equatable {}

class SendOtpInitial extends SendOtpState {
  @override
  List<Object> get props => [];
}

class SendOTPLoading extends SendOtpState {
  @override
  List<Object> get props => [];
}

class SendOtpSuccess extends SendOtpState {
  AuthResponseModel authResponseModel = AuthResponseModel();
  SendOtpSuccess(this.authResponseModel);
  @override
  List<Object> get props => [authResponseModel];
}

class SendOtpError extends SendOtpState {
  final String error;
  SendOtpError(this.error);
  @override
  List<Object> get props => [];
}
