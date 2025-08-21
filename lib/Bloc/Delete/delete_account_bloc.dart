import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/account_api.dart';
import 'package:ezkrt/Models/delete_account_model.dart';
import 'package:ezkrt/Models/deletion_reasons_model.dart';

part 'delete_account_event.dart';
part 'delete_account_state.dart';

class DeleteAccountBloc extends Bloc<DeleteEvent, DeleteAccountState> {
  AccountApi accountApi = AccountApi();
  DeleteAccountBloc() : super(DeleteAccountInitial()) {
    on<DeleteAccountEvent>((event, emit) async {
      emit(const DeleteAccountLoading());
      try {
        final result = await accountApi.deleteMyAccount(event.reason);
        if (result.status == 200 && result.error == false) {
          emit(DeleteAccountSuccess(result));
        } else {
          emit(DeleteAccountError(result.message));
        }
      } catch (e) {}
    });
    on<GetDeleteReasonsEvent>((event, emit) async {
      emit(GetDeleteReasonsLoading());
      try {
        final result = await accountApi.getDeleteReasons();
        if (result.status == 200 && result.error == false) {
          emit(GetDeleteReasonsSuccess(result));
        } else {
          emit(GetDeleteReasonsFailure());
        }
      } catch (e) {}
    });
  }
}
