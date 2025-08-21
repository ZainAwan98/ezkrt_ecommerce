// ignore_for_file: must_be_immutable

part of 'coupon_bloc.dart';

abstract class CouponState extends Equatable {}

class CouponInitial extends CouponState {
  @override
  List<Object> get props => [];
}

class CouponLoading extends CouponState {
  @override
  List<Object> get props => [];
}

// class VoucherLoading extends CouponState {
//   @override
//   List<Object> get props => [];
// }

class CouponApplySuccess extends CouponState {
  @override
  List<Object> get props => [];
}

class CouponRemoveSuccess extends CouponState {
  @override
  List<Object> get props => [];
}

class CouponError extends CouponState {
  String Error;
  CouponError(this.Error);
  @override
  List<Object> get props => [];
}
