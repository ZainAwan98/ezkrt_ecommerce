part of 'registration_bloc.dart';

abstract class RegistrationEvent extends Equatable {}

class RegistrationDataSendEvent extends RegistrationEvent {
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final String password;
  final String countryId;
  final String genderId;

  final String psgdpr;

  RegistrationDataSendEvent({
   required this.firstName,
   required this.lastName,
   required this.phone,
   required this.email,
   required this.password,
   required this.countryId,
   required this.genderId,
   required this.psgdpr,
  });
  @override
  List<Object> get props => [firstName, lastName];
}
