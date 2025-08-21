import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Models/daily_deals_response_model.dart';

import '../../Api Services/Api Base/daily_deals_api.dart';

part 'daily_deals_event.dart';
part 'daily_deals_state.dart';

class DailyDealsBloc extends Bloc<DailyDealsEvent, DailyDealsState> {
  DailyDealsBloc() : super(DailyDealsInitial()) {
    DailyDealsAPi dailyDealsAPi = DailyDealsAPi();
    on<DailyDealsFetchEvent>((event, emit) async {
      emit(DailyDealsInitial());
      try {
        var response = await dailyDealsAPi.getDailyDeals(event.apiUrlSlug);
        if (response.status == 200 && response.error == false) {
          emit(DailyDealsSuccess(response));
        }
      } catch (e) {
        emit(DailyDealsError());
        log("Daily Deals Error: $e");
      }
    });
  }
}
