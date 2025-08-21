import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';

import '../../Api Services/Api Base/contact_api.dart';

part 'contact_event.dart';
part 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactApi contactapi = ContactApi();
  ContactBloc() : super(ContactInitial()) {
    on<SubmitContact>((event, emit) async {
      emit(ContactLoading());

      var response = await contactapi.submitContact(event.body);
      if (response.status == 200) {
        emit(ContactSuccess(response));
      } else {
        log(response.status.toString());
        emit(ContactError(response.message.toString()));
      }
    });
  }
}
