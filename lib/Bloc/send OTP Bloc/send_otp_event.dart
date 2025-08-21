part of 'send_otp_bloc.dart';

abstract class SendOtpEvent extends Equatable {}

class SendOTPNow extends SendOtpEvent {
  final String phone;
  final String countryId;
  final String type;
  SendOTPNow(
      {required this.phone, required this.countryId, required this.type});
  @override
  List<Object> get props => [];
}
