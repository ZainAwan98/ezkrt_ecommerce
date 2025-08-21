import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/product_detail_api.dart';

import '../../Models/product_detail_model.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailApi productDetailApi = ProductDetailApi();
  ProductDetailBloc() : super(ProductDetailLoading()) {
    on<GetProductDetail>(
      (event, emit) async {
        emit(ProductDetailLoading());
        // try {
        var response = await productDetailApi.getProductDetail(
            event.productID, event.body);
        // log(response..toString());
        if (response.status == 200) {
          emit(
            ProductDetailSuccess(response),
          );
        } else if (response.status == 404) {
          emit(
            ProductDetailNotFound(response),
          );
        } else {
          emit(
            ProductDetailError(response.message),
          );
        }
        // } catch (e) {
        // }
      },
    );
    // on<GetAttributes>((event, emit) async {
    //   emit(ProductDetailLoading());
    //   // try {
    //   var response = await productDetailApi.getProductDetail(event.productID,);
    //   // log(response..toString());
    //   if (response.status == 200) {
    //     emit(ProductDetailSuccess(response));
    //   } else {
    //     emit(ProductDetailError());
    //   }
    //   // } catch (e) {
    //   // }
    // });
  }
}
