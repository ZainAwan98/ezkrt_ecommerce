part of 'contact_bloc.dart';

abstract class ContactEvent extends Equatable {}

class SubmitContact extends ContactEvent {
  Map<String, String> body;
  SubmitContact(this.body);
  @override
  List<Object> get props => [];
}
