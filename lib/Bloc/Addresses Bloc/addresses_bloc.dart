import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/address_api.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:flutter/widgets.dart';

import '../../Models/address_list_model.dart';

part 'addresses_event.dart';
part 'addresses_state.dart';

class AddressesBloc extends Bloc<AddressesBlocEvent, AddressesBlocState> {
  AddressApi addressApi = AddressApi();
  AddressesBloc() : super(AddressesBlocInitial()) {
    on<GetAddressList>((event, emit) async {
      emit(AddressesBlocLoading());
      var response = await addressApi.getAddressesList(event.context);
      if (response.status == 200 && response.error == false) {
        emit(AddressesBlocSuccess(response));
      } else {
        emit(AddressesBlocError(error: response.message.toString()));
      }
    });

    on<DeleteAddress>((event, emit) async {
      emit(AddressesBlocLoading());
      var response = await addressApi.deleteAddresses(event.id, event.context);
      if (response.status == 200 && response.error == false) {
        emit(DeleteAddressSuccess(response));
      } else {
        emit(AddressesBlocError(error: response.message.toString()));
      }
    });

    on<AddNewAddress>((event, emit) async {
      emit(AddressesBlocLoading());
      var response = await addressApi.addNewAddress(event.body);
      if (response.status == 200 && response.error == false) {
        emit(NewAddressesBlocSuccess(response));
      } else {
        emit(AddressesBlocError(error: response.message.toString()));
      }
    });
  }
}
