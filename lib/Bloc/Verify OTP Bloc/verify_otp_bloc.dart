import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/login_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Api Services/Api Base/Verify_otp_api.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  AuthResponseModel authResponseModel = AuthResponseModel();
  VerifyOTPBaseClass verifyOTPBaseClass = VerifyOTPBaseClass();
  VerifyOtpBloc() : super(VerifyOtpInitial()) {
    on<SendOTPToVeify>((event, emit) async {
      emit(VerifyLoading());
      try {
        var response = await verifyOTPBaseClass.verifyOTPRequest(
            event.otp, event.type, event.phone, event.countryId);

        if (response.status == 200 && response.error == false) {
          emit(VerifySuccess(response));
        } else if (response.status == 422) {
          emit(VerifyOtpError(response.message.toString()));
        } else {
          emit(VerifyOtpError(response.message.toString()));
        }
      } catch (e) {
        emit(VerifyOtpError(e.toString()));
        log("Failedddddd$e");
      }
    });
  }
}
