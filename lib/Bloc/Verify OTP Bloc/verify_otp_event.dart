part of 'verify_otp_bloc.dart';

abstract class VerifyOtpEvent extends Equatable {}

class SendOTPToVeify extends VerifyOtpEvent {
  final String otp;
  final String phone;
  final String countryId;
  final String type;

  SendOTPToVeify(
      {required this.otp,
      required this.countryId,
      required this.phone,
      required this.type});
  @override
  List<Object> get props => [];
}
