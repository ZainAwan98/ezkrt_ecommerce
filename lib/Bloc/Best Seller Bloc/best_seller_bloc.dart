import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/best_seller_response_model.dart';

import '../../Api Services/Api Base/best_seller_api.dart';

part 'best_seller_event.dart';
part 'best_seller_state.dart';

class BestSellerBloc extends Bloc<BestSellerEvent, BestSellerState> {
  BestSellerAPi bestSellerAPi = BestSellerAPi();

  BestSellerBloc() : super(BestSellerInitial()) {
    on<BestSellerFetchDataEvent>((event, emit) async {
      emit(BestSellerInitial());
      // try {
      emit(BestSellerLoading());
      var response = await bestSellerAPi.getBestSellereData(event.api_url_slug);
      if (response.status == 200 && response.error == false) {
        emit(BestSellerSuccess(response));
        //   }
        // } catch (e) {
        //   log("Best Seller Error: $e");
      }
    });
  }
}
