// ignore_for_file: must_be_immutable

part of 'coupon_bloc.dart';

abstract class CouponEvent extends Equatable {}

class ApplyCouponEvent extends CouponEvent {
  Map<String, String> body;
  ApplyCouponEvent(this.body);
  @override
  List<Object> get props => [];
}

class RemoveCouponEvent extends CouponEvent {
  Map<String, String> body;
  RemoveCouponEvent(this.body);
  @override
  List<Object> get props => [];
}
