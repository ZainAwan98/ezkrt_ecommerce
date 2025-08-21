import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/coupon_api.dart';

part 'coupon_event.dart';
part 'coupon_state.dart';

class CouponBloc extends Bloc<CouponEvent, CouponState> {
  CouponApi couponApi = CouponApi();
  CouponBloc() : super(CouponInitial()) {
    on<ApplyCouponEvent>((event, emit) async {
      emit(CouponLoading());
      try {
        var response = await couponApi.applyCoupon(event.body);

        if (response.status == 200) {
          emit(CouponApplySuccess());
        } else {
          emit(CouponError(response.message.toString()));
        }
      } catch (e) {
        log("Apply Coupon Event Error: $e");
      }
    });

    on<RemoveCouponEvent>((event, emit) async {
      emit(CouponLoading());
      try {
        var response = await couponApi.removeCoupon(event.body);
        if (response.status == 200) {
          emit(CouponRemoveSuccess());
        } else {
          emit(CouponError(response.message.toString()));
        }
      } catch (e) {
        log("Remove Coupon Event Error: $e");
      }
    });
  }
}
