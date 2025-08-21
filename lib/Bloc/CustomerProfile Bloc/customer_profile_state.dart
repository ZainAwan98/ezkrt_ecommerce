// ignore_for_file: must_be_immutable

part of 'customer_profile_bloc.dart';

abstract class CustomerProfileState extends Equatable {}

class CustomerProfileInitial extends CustomerProfileState {
  @override
  List<Object> get props => [];
}

class CustomerProfileLoading extends CustomerProfileState {
  @override
  List<Object> get props => [];
}

class CustomerProfileSuccess extends CustomerProfileState {
  CustomerProfileModel customerProfileModel = CustomerProfileModel();
  CustomerProfileSuccess(this.customerProfileModel);
  @override
  List<Object> get props => [customerProfileModel];
}

class UpdateProfileSuccess extends CustomerProfileState {
  CustomerProfileModel customerProfileModel = CustomerProfileModel();
  UpdateProfileSuccess(this.customerProfileModel);
  @override
  List<Object> get props => [customerProfileModel];
}

class GetDiscountListSuccess extends CustomerProfileState {
  DiscountListModel discountListModel = DiscountListModel();
  GetDiscountListSuccess(this.discountListModel);
  @override
  List<Object> get props => [discountListModel];
}
class GetCreditSlipSuccess extends CustomerProfileState {
  DiscountListModel discountListModel = DiscountListModel();
  GetCreditSlipSuccess(this.discountListModel);
  @override
  List<Object> get props => [discountListModel];
}
class GetCreditSlipError extends CustomerProfileState {
  DiscountListModel discountListModel = DiscountListModel();
  GetCreditSlipError(this.discountListModel);
  @override
  List<Object> get props => [discountListModel];
}

class GetDiscountListError extends CustomerProfileState {
  final String errorr;
  GetDiscountListError(this.errorr);
  @override
  List<Object> get props => [errorr];
}

class CustomerProfileError extends CustomerProfileState {
  final String error;
  CustomerProfileError(this.error);
  @override
  List<Object> get props => [error];
}
