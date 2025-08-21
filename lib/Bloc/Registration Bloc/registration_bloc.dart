import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/registeration_api.dart';

part 'registration_event.dart';
part 'registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  RegistrationApi registrationApi = RegistrationApi();
  RegistrationBloc() : super(RegistrationInitial()) {
    on<RegistrationDataSendEvent>((event, emit) async {
      emit(RegistrationLoading());
      try {
        var response = await registrationApi.sendRegistrationData(
            event.firstName,
            event.lastName,
            event.email,
            event.password,
            event.phone,
            event.countryId,
            event.genderId,
           
            event.psgdpr);

        if (response.status == 200 && response.error == false) {
          log("Registration Doneeeeeee");
          emit(RegistrationSuccess());
        } else if (response.status == 422) {
          emit(RegistrationError(response.message!));
        }
      } catch (e) {
        emit(RegistrationError("response.message"));
        log("Failedddddd$e");
      }
    });
  }
}
