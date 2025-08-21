import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/product_listing_api.dart';

import '../../Models/product_listing_model.dart';

part 'product_listing_event.dart';
part 'product_listing_state.dart';

class ProductListingBloc
    extends Bloc<ProductListingEvent, ProductListingState> {
  ProductListingApi productListingApi = ProductListingApi();
  ProductListingBloc() : super(ProductListingInitial()) {
    on<GetProductListing>((event, emit) async {
      emit(ProductListingLoading());
      try {
        var response = await productListingApi.getProductListingDetail(
            event.body, event.sortOrder, event.resultsPerPage, event.pageNo);
        if (response.status == 200) {
          emit(ProductListingSuccess(response));
        } else {
          emit(ProductListingError(response.error.toString()));
        }
      } catch (e) {}
    });

    on<GetRandomListing>((event, emit) async {
      emit(ProductListingLoading());
      // product-list&id_category=106&page=1&order=&resultsPerPage=20
      try {
        var response =
            await productListingApi.getRandomListing(event.method, event.body);

        if (response.status == 200) {
          emit(
            RandomListingSuccess(response, response.data!.searchResult),
          );
        } else {
          emit(ProductListingError(response.error.toString()));
        }
      } catch (e) {}
    });
    on<GetPaginationData>((event, emit) async {
      emit(ProductListingLoading());
      try {
        var response = await productListingApi.getPaginationData(
          event.body,
          event.categoryId,
        );

        if (response.status == 200) {
          emit(RandomListingSuccess(response, response.data!.searchResult));
        } else {
          emit(ProductListingError(response.error.toString()));
        }
      } catch (e) {}
    });
  }
}
