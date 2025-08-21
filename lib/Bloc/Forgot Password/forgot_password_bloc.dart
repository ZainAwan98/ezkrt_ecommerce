import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/forgot_password_api.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordApi forgotPasswordApi = ForgotPasswordApi();
  ForgotPasswordBloc() : super(ForgotPasswordInitial()) {
    on<ResetPasswordEvent>((event, emit) async {
      emit(ForgotPasswordLoading());
      try {
        var response = await forgotPasswordApi.resetPassword(
            event.recoveryID, event.type, event.countryID);

        if (response.status == 200 && response.error == false) {
          emit(ForgotPasswordSuccess());
        } else if (response.status == 422) {
          emit(ForgotPasswordError(response.message.toString()));
        } else {
          emit(ForgotPasswordError(response.message.toString()));
        }
      } catch (e) {
        emit(ForgotPasswordError(e.toString()));
        log("Failedddddd$e");
      }
    });
  }
}
