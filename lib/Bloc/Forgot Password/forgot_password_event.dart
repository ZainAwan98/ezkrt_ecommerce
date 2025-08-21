part of 'forgot_password_bloc.dart';

abstract class ForgotPasswordEvent extends Equatable {}

class ResetPasswordEvent extends ForgotPasswordEvent {
  final String recoveryID;
  final String type;
  final String countryID;

  ResetPasswordEvent(this.recoveryID, this.type, this.countryID);
  @override
  List<Object> get props => [];
}
