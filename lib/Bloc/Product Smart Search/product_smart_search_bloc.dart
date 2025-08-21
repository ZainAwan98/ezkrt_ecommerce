import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../Api Services/Api Base/smart_search_api.dart';
import '../../Models/product_smart_search_model.dart';

part 'product_smart_search_event.dart';
part 'product_smart_search_state.dart';

class ProductSmartSearchBloc
    extends Bloc<ProductSmartSearchEvent, ProductSmartSearchState> {
  ProductSmartSearch productSmartSearch = ProductSmartSearch();
  ProductSmartSearchBloc() : super(ProductSmartSearchInitial()) {
    on<ProductSearchEvent>((event, emit) async {
      emit(ProductSmartSearchLoading());
      try {
        var response = await productSmartSearch.getSearchData(
          event.s,
          event.id_lang,
          event.id_category,
          event.resultsPerPage,
        );

        if (response.status == 200 && response.error == false) {
          log("Search Doneeeeeee");
          emit(ProductSmartSearchSuccess(response));
        } else if (response.status == 422) {
          emit(ProductSmartSearchError(response.message!));
        }
      } catch (e) {
        emit(ProductSmartSearchError("response.message"));
        log("Failedddddd$e");
      }
    });
  }
}
