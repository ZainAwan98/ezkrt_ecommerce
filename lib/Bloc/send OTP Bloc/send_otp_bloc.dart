import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/Verify_otp_api.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';

part 'send_otp_event.dart';
part 'send_otp_state.dart';

class SendOtpBloc extends Bloc<SendOtpEvent, SendOtpState> {
  VerifyOTPBaseClass verifyOTPBaseClass = VerifyOTPBaseClass();
  SendOtpBloc() : super(SendOtpInitial()) {
    on<SendOTPNow>((event, emit) async {
      emit(SendOTPLoading());
      try {
        var response = await verifyOTPBaseClass.sendOTPRequest(
            event.countryId, event.phone, event.type);

        if (response.status == 200 && response.error == false) {
          emit(SendOtpSuccess(response));
        } else if (response.status == 422) {
          emit(SendOtpError(response.message.toString()));
        }
      } catch (e) {
        emit(SendOtpError(e.toString()));
        log("Failedddddd$e");
      }
    });
  }
}
