import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/save_cart_api.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/get_cart_model.dart';

import '../../Models/saved_cart_detail_model.dart';
import '../../Models/saved_cart_list_model.dart';

part 'save_cart_event.dart';
part 'save_cart_state.dart';

class SaveCartBloc extends Bloc<SaveCartEvent, SaveCartState> {
  SavedCartApi savedCartApi = SavedCartApi();
  SaveCartBloc() : super(SaveCartInitial()) {
    on<SaveCartDataEvent>((event, emit) async {
      emit(SaveCartLoading());
      var response = await savedCartApi.saveCart(event.idCart, event.cartName);
      if (response.status == 200) {
        emit(SaveCartSuccess(response));
      } else {
        emit(SaveCartError(response.message.toString()));
      }
    });

    on<GetSaveCartListEvent>((event, emit) async {
      emit(SaveCartLoading());
      var response = await savedCartApi.saveCartList(
          pageNumber: event.pageNumber, search: event.search);
      if (response.status == 200) {
        emit(SaveCartListSuccess(response));
      } else {
        emit(SaveCartError(response.message.toString()));
      }
    });

    on<GetSaveCartDetailEvent>((event, emit) async {
      emit(SaveCartLoading());
      var response = await savedCartApi.saveCartDetail(event.idCart);
      if (response.status == 200) {
        log("Save Cart Success");
        emit(SaveCartDetailSuccess(response));
      } else {
        log("Save Cart Error");
        emit(SaveCartError(response.message.toString()));
      }
    });

    on<DeleteSaveCartEvent>((event, emit) async {
      emit(SaveCartLoading());
      var response = await savedCartApi.deleteSaveCart(event.idsaveCart);
      if (response.status == 200) {
        emit(SaveCartDeleteSuccess(response));
      } else {
        emit(SaveCartDeleteError(response.error.toString()));
      }
    });
    on<LoadSaveCartEvent>((event, emit) async {
      emit(LoadSaveCartLoading());
      var response = await savedCartApi.loadSaveCart(event.idsaveCart);
      if (response.status == 200) {
        emit(LoadSaveCartSuccess(response));
      } else {
        emit(LoadSaveCartError(response.error.toString()));
      }
    });
  }
}
