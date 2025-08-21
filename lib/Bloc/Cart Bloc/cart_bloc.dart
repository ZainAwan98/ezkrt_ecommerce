import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/cart_api.dart';
import 'package:ezkrt/Models/add_to_cart_model.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/get_cart_model.dart';
import 'package:ezkrt/Models/payment_option_list_model.dart';
import 'package:ezkrt/Utils/getter_setter.dart';
import 'package:flutter/cupertino.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../Models/delivery_option_list_model.dart';
import '../../Models/sync_cart_model.dart';
import '../../Models/update_cart_model.dart';
import '../../Utils/app_logs.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final sharedPreferencesService = SharedPreferencesService();
  CartApi cartApi = CartApi();
  CartBloc() : super(CartInitial()) {
    on<GetCartEvent>((event, emit) async {
      emit(CartLoading());

      var response = await cartApi.getCart(
          event.cartId,  event.context);
      if (response.status == 200) {
        if (response.message == "No cart found") {
          emit(CartError(response.message.toString()));
        } else {
          emit(GetCartSuccess(response));
        }
        if (sharedPreferencesService.getString('cart_Id').isEmpty) {
          if (response.data!.cartDetails != null) {
            sharedPreferencesService.setString(
                'cart_Id', response.data!.cartDetails!.idCart.toString());
          }
        }
      } else {
        emit(CartError(response.message.toString()));
        log(response.status.toString());
      }
    });

    on<AddToCartEvent>((event, emit) async {
      var response = await cartApi.createcart(event.body);
      if (response.status == 200) {
        emit(AddToCartSuccess(response));
      } else {
        emit(CartError(response.message.toString()));
      }
    });

    on<UpdateCartEvent>((event, emit) async {
      emit(UpdateCartLoading());
      // try {
      var response = await cartApi.updateCart(event.body);
      if (response.status == 200) {
        emit(
          UpdateCartSuccess(response),
        );
      } else {
        emit(UpdateCartError(response.message.toString()));
      }
      // } catch (e) {
      //   log("Update cart Event Error: $e");
      // }
    });

    on<SyncCartEvent>((event, emit) async {
      try {
        var response =
            await cartApi.syncCart(event.body, event.tooken, event.context);
        if (response.status == 200) {
          emit(SyncCartSuccess(response));
        } else {
          emit(CartError(response.error.toString()));
        }
      } catch (e) {
        log("Sync Cart Error: $e");
      }
    });

    on<DeleteFromCartEvent>((event, emit) async {
      emit(UpdateCartLoading());
      try {
        var response = await cartApi.deleteFromCart(event.body);
        if (response.status == 200) {
          emit(DeleteFromCartSuccess(response));
        } else {
          emit(CartError(response.message.toString()));
        }
      } catch (e) {
        // log("product iD is ${event.b} and cart id is ${event.cartId}");
        log("Delete cart Event Error: $e");
      }
    });

    on<GetPaymentListEvent>((event, emit) async {
      emit(UpdateCartLoading());

      try {
        var response = await cartApi.getPaymentOptionsList(event.cartId);
        if (response.status == 200) {
          
          emit(GetPaymentListSuccess(response));
        } else {
          emit(CartError(response.message.toString()));
        }
      } catch (e) {
        // log("product iD is ${event.b} and cart id is ${event.cartId}");
        log("Get Payment Options cart Event Error: $e");
      }
    });
    on<RefreshCartEvent>((event, emit) async {});

    on<GetDeliveryAddressListEvent>((event, emit) async {
      emit(DelieveryAddressLoading());
      try {
        var response = await cartApi.getDeliveryOptionList(event.cartId);
        if (response.status == 200) {
          emit(DelieveryAddressSuccess(response));
        } else {
          emit(CartError(response.message.toString()));
        }
      } catch (e) {
        // log("product iD is ${event.b} and cart id is ${event.cartId}");
        log("Get Delievery Address List Event Error: $e");
      }
    });
  }
}
