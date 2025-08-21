import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/get_seller.dart';
import 'package:ezkrt/Bloc/Seller%20Bloc/seller_event.dart';
import 'package:ezkrt/Bloc/Seller%20Bloc/seller_state.dart';

class SellerBloc extends Bloc<SellerEvent, SellerState> {
  SellerAPi sellerApiClass = SellerAPi();
  SellerBloc() : super(SellerInitial()) {
    on<GetSellerEvent>((event, emit) async {
      emit(SellerLoading());
      try {
        var response =
            await sellerApiClass.getSellerData(event.method, event.idSeller);
        if (response.status == 200 && response.error == false) {
          emit(SellerSuccess(response));
        } else if (response.status == 422) {
          emit(SellerError(response.message.toString()));
        }
      } catch (e) {
        emit(SellerError(e.toString()));
        log("Get Seller event $e");
      }
    });
  }
}
