import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/coupon_api.dart';

import '../../Models/voucher_list_model.dart';

part 'voucher_event.dart';
part 'voucher_state.dart';

class VoucherBloc extends Bloc<VoucherEvent, VoucherState> {
  CouponApi couponApi = CouponApi();
  VoucherBloc() : super(VoucherLoading()) {
    on<GetVoucherList>((event, emit) async {
      emit(VoucherLoading());
      try {
        var response = await couponApi.voucherList();
        if (response.status == 200) {
          emit(GetVoucherListSuccess(response));
        } else {
          emit(GetVoucherError(response.message.toString()));
        }
      } catch (e) {
        log("Get vouchers Error: $e");
      }
    });
  }
}
