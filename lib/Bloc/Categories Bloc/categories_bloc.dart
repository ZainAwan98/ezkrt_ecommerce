import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/categories_api.dart';

import '../../Models/categories_response_model.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesApi categoriesApi = CategoriesApi();
  CategoriesBloc() : super(CategoriesInitial()) {
    on<GetCategories>((event, emit) async {
      emit(CategoriesLoading());
      try {
        final response = await categoriesApi.getCategoriesList();
        if (response.status == 200) {
          log(response.data!.topLevelCategories.toString());
          emit(CategoriesSuccess(categoriesModel: response));
        } else {
          emit(
            CategoriesError(
              error: response.error.toString(),
            ),
          );
        }
      } catch (e) {}
    });
  }
}
