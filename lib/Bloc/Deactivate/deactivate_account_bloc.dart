import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/account_api.dart';
import 'package:ezkrt/Models/deactivate_account_model.dart';

part 'deactivate_account_event.dart';
part 'deactivate_account_state.dart';

class DeactivateAccountBloc
    extends Bloc<DeactivateAccountEvent, DeactivateAccountState> {
  AccountApi accountApi = AccountApi();

  DeactivateAccountBloc() : super(DeactivateAccountInitial()) {
    on<DeactivateAccountEvent>((event, emit) async {
      emit(const DeactivateAccountLoading());
      try {
        final result = await accountApi.deactivateAccount();
        log(result.status.toString());
        log(result.error.toString());
        if (result.status == 200 && result.error == false) {
          emit(DeactivateAccountSuccess(result));
        } else {
          emit(DeactivateAccountError(result.message));
        }
      } catch (e) {}
    });
  }
}
