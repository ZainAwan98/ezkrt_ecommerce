import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/login_api.dart';
import 'package:ezkrt/Models/login_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginApi loginApi = LoginApi();
  LoginBloc() : super(LoginInitial()) {
    on<NewLoginEvent>((event, emit) async {
      emit(LoginLoading());
      try {
        var response = await loginApi.logIn(
          event.email,
          event.password,
        );
        if (response.status == 200 && response.error == false) {
          emit(LoginSuccess(response));
        } else if (response.status == 422) {
          emit(LoginError(response.message.toString()));
        } else {
          emit(LoginError(response.message.toString()));
        }
      } catch (e) {
        emit(LoginError(e.toString()));
        log("Failedddddd$e");
      }
    });

    on<GoogleLoginEvent>((event, emit) async {
      emit(LoginLoading());
      try {
        var response = await loginApi.socialLogin(event.firstName,
            event.lastName, event.email, event.accountId, event.type);
        if (response.status == 200 && response.error == false) {
          emit(LoginSuccess(response));
        } else if (response.status == 422) {
          emit(LoginError(response.message.toString()));
        } else {
          emit(LoginError(response.message.toString()));
        }
      } catch (e) {
        emit(LoginError(e.toString()));
        log("Failedddddd$e");
      }
    });

    // on<FacebookLoginEvent>((event, emit) async {
    //   emit(LoginLoading());
    //   try {
    //     var response = await loginApi.socialLogin(event.firstName,
    //         event.lastName, event.email, event.lastName, event.type);
    //     if (response.status == 200 && response.error == false) {
    //       emit(LoginSuccess(response));
    //     } else if (response.status == 422) {
    //       emit(LoginError(response.message.toString()));
    //     } else {
    //       emit(LoginError(response.message.toString()));
    //     }
    //   } catch (e) {
    //     emit(LoginError(e.toString()));
    //     log("Failedddddd$e");
    //   }
    // });
  }
}
