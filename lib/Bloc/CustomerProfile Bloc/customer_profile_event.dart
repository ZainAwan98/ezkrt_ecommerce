part of 'customer_profile_bloc.dart';

abstract class CustomerProfileEvent extends Equatable {}

class GetCustomerProfile extends CustomerProfileEvent {
  BuildContext context;
  GetCustomerProfile(this.context);
  @override
  List<Object> get props => [];
}

class UpdateCustomerProfile extends CustomerProfileEvent {
  var body;
  UpdateCustomerProfile(
    this.body,
  );
  @override
  List<Object> get props => [];
}

class GetDiscountList extends CustomerProfileEvent {
  GetDiscountList();
  @override
  List<Object> get props => [];
}
