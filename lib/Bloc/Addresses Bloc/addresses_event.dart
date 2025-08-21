part of 'addresses_bloc.dart';

abstract class AddressesBlocEvent extends Equatable {}

class GetAddressList extends AddressesBlocEvent {
  BuildContext context;
  GetAddressList(this.context);
  @override
  List<Object> get props => [];
}

class DeleteAddress extends AddressesBlocEvent {
  final String id;
  BuildContext context;
  DeleteAddress(this.id, this.context);
  @override
  List<Object> get props => [id];
}

class AddNewAddress extends AddressesBlocEvent {
  final Map<String, String> body;

  AddNewAddress(this.body);
  @override
  List<Object> get props => [];
}
