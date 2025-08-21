/*
 * File: wishlish_bloc.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/wishlist_api.dart';
import 'package:ezkrt/Models/auth_reponse_model.dart';
import 'package:ezkrt/Models/create_wishlist_model.dart';
import 'package:ezkrt/Models/get_wishlist_model.dart';
import 'package:ezkrt/Models/wishlist_products_model.dart';

import '../../Models/add_to_wishlist_model.dart';
import '../../Utils/app_logs.dart';

part 'wishlish_event.dart';
part 'wishlish_state.dart';

class WishlishtBloc extends Bloc<WishlishEvent, WishlistState> {
  WishlistApi wishlistApi = WishlistApi();

  WishlishtBloc() : super(WishlistInitial()) {
    on<GetWishList>((event, emit) async {
      emit(WishlistLoading());
      try {
        var response = await wishlistApi.getWishList(
            pageNumber: event.pageNumber, productId: event.productId);
        if (response.status == 200) {
          emit(GetWishlistSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {}
    });

/* -------------------------------------------------------------------------- */
/*                            GET WISHLIST PRODUCTS                           */
/* -------------------------------------------------------------------------- */

    on<GetWishListProducts>((event, emit) async {
      emit(WishlistLoading());
      try {
        var response = await wishlistApi.getWishListProducts(event.wishlistId);
        if (response.status == 200) {
          emit(WishlistProductsSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {
        AppLogs.applog("", "$e");
      }
    });

/* -------------------------------------------------------------------------- */
/*                               DELETE WISHLIST                              */
/* -------------------------------------------------------------------------- */

    on<DeleteWishList>((event, emit) async {
      emit(WishlistLoading());
      try {
        var response = await wishlistApi.deleteWishlist(event.idWishlist);
        if (response.status == 200) {
          emit(DeleteWishlistSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {}
    });

    /* -------------------------------------------------------------------------- */
    /*                               CREATE WISHLIST                              */
    /* -------------------------------------------------------------------------- */
    on<CreateWishlist>((event, emit) async {
      emit(WishlistLoading());
      try {
        var response = await wishlistApi.createWishlist(event.name);
        if (response.status == 200) {
          emit(CreateWishlistSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {
        AppLogs.applog("", "drth");
      }
    });

/* -------------------------------------------------------------------------- */
/*                               ADD TO WISHLIST                              */
/* -------------------------------------------------------------------------- */

    on<AddToWishList>((event, emit) async {
      emit(WishlistLoading());
      try {
        var response = await wishlistApi.addToWishlist(event.body);
        if (response.status == 200) {
          emit(AddToWishlistSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {
        AppLogs.applog("", "drth");
      }
    });

    /* -------------------------------------------------------------------------- */
    /*                           DELETE WISHLIST PRODUCT                          */
    /* -------------------------------------------------------------------------- */
    on<DeleteProductFromWishList>((event, emit) async {
      emit(WishlistLoading());
      AppLogs.applog("", event.body.toString());
      try {
        var response = await wishlistApi.deleteWishlistProducts(event.body);
        if (response.status == 200) {
          emit(DeleteWishlistProductSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {
        AppLogs.applog("Delet product from wishlist Error", "$e");
      }
    });

    on<RenameWishList>((event, emit) async {
      emit(RenameWishlistLoading());
      try {
        var response = await wishlistApi.renameWishlist(event.body);
        if (response.status == 200) {
          emit(renameWishlistSuccess(response));
        } else {
          emit(WishlistError(response.error.toString()));
        }
      } catch (e) {
        AppLogs.applog("Rename wishlist Error:", " $e");
      }
    });

    on<CartFromWishlist>((event, emit) async {
      emit(CartFromWishlistLoading());
      try {
        var response =
            await wishlistApi.cartFromWishlist(event.body, event.endPoint);
        if (response.status == 200) {
          emit(CartFromWishlistSuccess(response));
        } else {
          emit(WishlistError(response.message.toString()));
        }
      } catch (e) {
        AppLogs.applog("Cart from wishlist Error:", " $e");
      }
    });
  }
}
