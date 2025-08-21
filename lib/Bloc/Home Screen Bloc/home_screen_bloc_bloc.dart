import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Models/home_page_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Api Services/Api Base/home_screen_api_base.dart';

part 'home_screen_bloc_event.dart';
part 'home_screen_bloc_state.dart';

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenState> {
  HomeScreenAPi homeScreenAPi = HomeScreenAPi();

  HomeScreenBloc() : super(HomeScreenBlocInitial()) {
    on<HomeScreenFetchDataEvent>((event, emit) async {
      emit(HomeScreenBlocLoading());
      try {
        final result = await homeScreenAPi.getHomePageData(event.endPoint);
        if (result.status == 200 && result.error == false) {
          emit(HomeScreenBlocSuccess(result));
        } else {
          emit(HomeScreenBlocError());
        }
      } catch (e) {
        if (kDebugMode) {
          log(e.toString());
          log("This is token: ${sharedPreferencesService.getString('installationId')}");
        }
      }
    });
  }
}
