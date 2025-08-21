// /*
//  * File: checkoutscreen.dart
//  * ------------------------
//  * Created By: Mubashir Nawaz
//  * Last Modified By: Mubashir Nawaz
//  * Last Modified Date:21/10/2024.
//  */

// // Your Dart code goes here

// import 'dart:developer';
// import 'dart:io';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:ezkrt/Api%20Services/Api%20Base/coupon_api.dart';
// import 'package:ezkrt/Api%20Services/Api%20Base/order_api.dart';
// import 'package:ezkrt/Api%20Services/api_urls.dart';
// import 'package:ezkrt/Bloc/Coupon%20Bloc/coupon_bloc.dart';
// import 'package:ezkrt/CCavenue/lib/pages/webview_page.dart';
// import 'package:ezkrt/Models/address_list_model.dart';
// import 'package:ezkrt/Models/order_create_model.dart' as or;
// import 'package:ezkrt/view/screens/order_failed.dart';
// import 'package:ezkrt/view/screens/product_detail_screen.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import 'package:sizer/sizer.dart';
// import 'package:url_launcher/url_launcher.dart';

// import '../../Api Services/Api Header/api_header.dart';
// import '../../Bloc/Addresses Bloc/addresses_bloc.dart';
// import '../../Bloc/Cart Bloc/cart_bloc.dart';
// import '../../Bloc/Order Bloc/order_bloc.dart';
// import '../../Bloc/Saved Cart Bloc/save_cart_bloc.dart';
// import '../../Bloc/Voucher Bloc/voucher_bloc.dart';
// import '../../Models/payment_option_list_model.dart';
// import '../../Package Files/blurry_container.dart';
// import '../../Utils/app_colors.dart';
// import '../../Utils/app_images.dart';
// import '../../Utils/app_strings.dart';
// import '../../Utils/navigation_funtions.dart';
// import '../../Utils/padding.dart';
// import '../../Utils/sized_boxes.dart';
// import '../../Utils/snackbar.dart';
// import '../../Utils/text_styles.dart';
// import '../Widgets/Registration/blue_rectangle_button.dart';
// import '../Widgets/Registration/blue_rectangle_button2.dart';
// import 'all_addressess.dart';
// import 'order_success_screen.dart';
// import 'vouchers_screen.dart';

// class ChekOutScreen extends StatefulWidget {
//   final String cartId;
//   final bool isback;
//   final bool fromReOrder;
//   final PersistentTabController controller;
//   const ChekOutScreen({
//     super.key,
//     required this.cartId,
//     this.isback = false,
//     required this.fromReOrder,
//     required this.controller,
//   });

//   @override
//   State<ChekOutScreen> createState() => _ChekOutScreenState();
// }

// class _ChekOutScreenState extends State<ChekOutScreen> {
//   SaveCartBloc saveCartBloc = SaveCartBloc();
//   TextEditingController cartNameController = TextEditingController();
//   TextEditingController instructionController = TextEditingController();
//   CartBloc cartBloc = CartBloc();
//   AddressesBloc addressesBloc = AddressesBloc();
//   CartBloc paymentBloc = CartBloc();
//   CartBloc addressBloc = CartBloc();
//   CouponApi couponApi = CouponApi();
//   String idAddressDelivery = '';
//   OrderBloc orderBloc = OrderBloc();
//   OrderApi orderApi = OrderApi();
//   bool checkBoxVal = true;
//   VoucherBloc voucherBloc = VoucherBloc();
//   bool invoiceDileveryaddressSame = true;
//   bool _isInvoiceAddressPresent = false;
//   bool _isBuildExecuted = false;
//   bool _isLoading = false;
//   bool _isAddressMatched = false;
//   final couponController = TextEditingController();
//   or.OrderCreateModel orderCreateModel = or.OrderCreateModel();
//   CouponBloc couponBloc = CouponBloc();
//   String selectedValue = "1";
//   String paymentValue = "...";
//   String carrierValue = "1";
//   String encValue = "";
//   String accessCode = "";
//   String paymentUrl = "";

//   @override
//   void initState() {
//     cartBloc = BlocProvider.of<CartBloc>(context);
//     cartBloc.add(GetCartEvent(
//         widget.fromReOrder
//             ? widget.cartId
//             : sharedPreferencesService.getString('cart_Id').toString(),
//         widget.controller,
//         context));
//     addressesBloc.add(GetAddressList(context));

//     super.initState();
//   }

//   Address? findMatchingDeliveryAddress(String id, List<Address> addresses) {
//     // Iterate over the list of addresses and check if the variable matches any of them.
//     for (Address address in addresses) {
//       if (address.idAddress.toString() == id) {
//         // If the variable matches, return the address.
//         return address;
//       }
//     }

//     // If no matching address is found, return null.
//     return null;
//   }

//   Address? findMatchingInvoiceAddress(String id, List<Address> addresses) {
//     // Iterate over the list of addresses and check if the variable matches any of them.
//     for (Address address in addresses) {
//       if (address.idAddress.toString() == id) {
//         // If the variable matches, return the address.
//         return address;
//       }
//     }

//     // If no matching address is found, return null.
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     _isBuildExecuted = true;
//     log("Builder is building");
//     return Scaffold(
//         resizeToAvoidBottomInset: true,
//         backgroundColor: AppColors.kwhite,
//         body: SafeArea(
//             child: Stack(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /* -------------------------------------------------------------------------- */
//                 /*                                   APP BAR                                  */
//                 /* -------------------------------------------------------------------------- */
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 5.w),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       widget.isback
//                           ? InkWell(
//                               onTap: () {
//                                 cartBloc.add(
//                                   GetCartEvent('', widget.controller, context),
//                                 );
//                                 Navigator.pop(context);
//                               },
//                               child: Padding(
//                                 padding: EdgeInsets.only(top: 1.h),
//                                 child: Icon(
//                                   Icons.arrow_back,
//                                   size: 5.h,
//                                 ),
//                               ),
//                             )
//                           : const SizedBox(),
//                       SizedBox(
//                         width: widget.isback ? 5.w : 0,
//                       ),
//                       Image.asset(
//                         "assets/icons/ezkrt_logo.png",
//                         height: 7.h,
//                       ),
//                     ],
//                   ),
//                 ),
//                 size2,

//                 /* -------------------------------------------------------------------------- */
//                 /*                                    TITLE                                   */
//                 /* -------------------------------------------------------------------------- */
//                 Container(
//                   color: AppColors.kprofileBackgroundColor,
//                   width: 100.w,
//                   height: 5.h,
//                   child: Padding(
//                     padding: EdgeInsets.only(top: 0.3.h),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Center(
//                           child: Text(
//                             'CHECKOUT',
//                             style: sans12bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 size1,
//                 /* -------------------------------------------------------------------------- */
//                 /*                              NAME ADDRESS BAR                              */
//                 /* -------------------------------------------------------------------------- */

//                 BlocConsumer<CartBloc, CartState>(
//                   bloc: cartBloc,
//                   buildWhen: (previous, current) {
//                     if (current is GetCartSuccess || current is CartError) {
//                       return true;
//                     } else {
//                       return false;
//                     }
//                   },
//                   listener: (context, state) {
//                     if (state is GetCartSuccess) {
//                       log('This is the idAddressDelivery:${state.getCartModel.data!.cartDetails!.idAddressDelivery}');
//                       setState(() {
//                         idAddressDelivery = state
//                             .getCartModel.data!.cartDetails!.idAddressDelivery
//                             .toString();
//                       });
//                       // if (state.getCartModel.data!.cartDetails!
//                       //         .idAddressInvoice !=
//                       //     null) {
//                       //   setState(() {
//                       //     _isInvoiceAddressPresent = true;
//                       //   });
//                       // } else {
//                       //   setState(() {
//                       //     _isInvoiceAddressPresent = false;
//                       //   });
//                       // }
//                       if (state.getCartModel.data!.cartDetails!
//                               .idAddressDelivery !=
//                           state.getCartModel.data!.cartDetails!
//                               .idAddressInvoice) {
//                         setState(() {
//                           invoiceDileveryaddressSame = false;
//                         });
//                       }

//                       _isLoading = false;
//                       addressBloc.add(GetDeliveryAddressListEvent(state
//                           .getCartModel.data!.cartDetails!.idCart
//                           .toString()));
//                     } else if (state is UpdateCartSuccess) {
//                       setState(() {
//                         _isLoading = false;
//                       });

//                       addressBloc.add(GetDeliveryAddressListEvent(state
//                           .updateCartModel.data!.cartDetails!.idCart
//                           .toString()));
//                     }
//                   },
//                   builder: (context, getstate) {
//                     if (getstate is CartLoading) {
//                       _isLoading = true;
//                       return const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Center(child: CircularProgressIndicator()),
//                         ],
//                       );
//                     } else if (getstate is GetCartSuccess) {
//                       if (kDebugMode) {
//                         // log("This is the loop id: ${getstate.getCartModel.data!.cartDetails!.idCart}");
//                       }

//                       /* -------------------------------------------------------------------------- */
//                       /*                                  PROODUCTS                                 */
//                       /* -------------------------------------------------------------------------- */
//                       return Expanded(
//                         child: SingleChildScrollView(
//                           child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Padding(
//                                   padding: padding5,
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         "Ship To",
//                                         style: sans12light,
//                                       ),
//                                       InkWell(
//                                         onTap: () {
//                                           pushScreen(
//                                             context,
//                                             withNavBar: true,
//                                             screen: AllAdressScreen(
//                                               controller: widget.controller,
//                                               fromCart: true,
//                                               cartId: getstate.getCartModel
//                                                   .data!.cartDetails!.idCart
//                                                   .toString(),
//                                               addressType:
//                                                   invoiceDileveryaddressSame
//                                                       ? "same"
//                                                       : "Delivery",
//                                             ),
//                                           ).then((_) {
//                                             setState(() {
//                                               cartBloc.add(
//                                                 GetCartEvent(
//                                                     getstate.getCartModel.data!
//                                                         .cartDetails!.idCart
//                                                         .toString(),
//                                                     widget.controller,
//                                                     context),
//                                               );
//                                               addressesBloc.add(
//                                                 GetAddressList(context),
//                                               );
//                                             });
//                                           });
//                                         },
//                                         child: _isAddressMatched
//                                             ? Text(
//                                                 "Change Address",
//                                                 style: sans12.copyWith(
//                                                     color: AppColors.kblue),
//                                               )
//                                             : Text(
//                                                 "Select",
//                                                 style: sans12.copyWith(
//                                                     color: AppColors.kblue),
//                                               ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 /* -------------------------------------------------------------------------- */
//                                 /*                               ADDRESSES BLOC                               */
//                                 /* -------------------------------------------------------------------------- */

//                                 BlocBuilder<AddressesBloc, AddressesBlocState>(
//                                   bloc: addressesBloc,
//                                   builder: (context, state) {
//                                     if (state is AddressesBlocSuccess) {
//                                       Address? matchingAddress =
//                                           findMatchingDeliveryAddress(
//                                               getstate
//                                                   .getCartModel
//                                                   .data!
//                                                   .cartDetails!
//                                                   .idAddressDelivery
//                                                   .toString(),
//                                               state.addressListModel.data!
//                                                   .address!);
//                                       if (matchingAddress != null) {
//                                         Future.delayed(
//                                             const Duration(seconds: 1), () {
//                                           setState(() {
//                                             _isAddressMatched = true;
//                                           });
//                                         });
//                                       } else {
//                                         Future.delayed(
//                                             const Duration(seconds: 1), () {
//                                           setState(() {
//                                             _isAddressMatched = false;
//                                           });
//                                         });
//                                       }
//                                       if (getstate.getCartModel.data!
//                                               .cartDetails!.idAddressInvoice !=
//                                           null) {
//                                         Future.delayed(
//                                             const Duration(seconds: 1), () {
//                                           setState(() {
//                                             _isInvoiceAddressPresent = true;
//                                           });
//                                         });
//                                       } else {
//                                         Future.delayed(
//                                             const Duration(seconds: 1), () {
//                                           setState(() {
//                                             _isInvoiceAddressPresent = false;
//                                           });
//                                         });
//                                       }
//                                       return matchingAddress == null
//                                           ? Padding(
//                                               padding: EdgeInsets.fromLTRB(
//                                                   3.w, 2.h, 3.w, 0),
//                                               child: Row(
//                                                 children: [
//                                                   InkWell(
//                                                     onTap: () {
//                                                       pushScreen(context,
//                                                           screen:
//                                                               AllAdressScreen(
//                                                             controller: widget
//                                                                 .controller,
//                                                             fromCart: true,
//                                                             cartId: getstate
//                                                                 .getCartModel
//                                                                 .data!
//                                                                 .cartDetails!
//                                                                 .idCart
//                                                                 .toString(),
//                                                             addressType:
//                                                                 invoiceDileveryaddressSame
//                                                                     ? "same"
//                                                                     : "Delivery",
//                                                           )).then((_) {
//                                                         setState(() {
//                                                           cartBloc.add(GetCartEvent(
//                                                               getstate
//                                                                   .getCartModel
//                                                                   .data!
//                                                                   .cartDetails!
//                                                                   .idCart
//                                                                   .toString(),
//                                                               widget.controller,
//                                                               context));
//                                                           addressesBloc.add(
//                                                             GetAddressList(
//                                                                 context),
//                                                           );
//                                                         });
//                                                       });
//                                                     },
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 1.w),
//                                                       child: Icon(
//                                                         Icons.location_on,
//                                                         color:
//                                                             AppColors.kgrey77,
//                                                         size: 18.sp,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   SizedBox(
//                                                     width: 3.w,
//                                                   ),
//                                                   Text(
//                                                     "Please Select Delivery Address",
//                                                     style: sans12light.copyWith(
//                                                         color: AppColors.kred),
//                                                   ),
//                                                 ],
//                                               ),
//                                             )
//                                           : ListTile(
//                                               leading: Icon(
//                                                 Icons.location_on,
//                                                 color: AppColors.kgrey77,
//                                                 size: 20.sp,
//                                               ),
//                                               title: Text(
//                                                 "${matchingAddress.address.toString()}  \n${matchingAddress.emirate.toString()}",
//                                                 style: sans10light,
//                                               ),
//                                               subtitle: Padding(
//                                                 padding: EdgeInsets.fromLTRB(
//                                                     0, 2.h, 0, 0),
//                                                 child: matchingAddress
//                                                             .phonenumber!
//                                                             .isEmpty ||
//                                                         matchingAddress
//                                                                 .phonenumber
//                                                                 .toString() ==
//                                                             ""
//                                                     ? Container()
//                                                     : Text(
//                                                         "+971 ${matchingAddress.phonenumber.toString()}",
//                                                         style: sans10light,
//                                                       ),
//                                               ),
//                                             );
//                                     } else if (state is AddressesBlocSuccess) {
//                                       return const Text("");
//                                     }
//                                     return const Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         CircularProgressIndicator(),
//                                       ],
//                                     );
//                                   },
//                                 ),

//                                 /* -------------------------------------------------------------------------- */
//                                 /*                               ADDRESSES BLOC                               */
//                                 /* -------------------------------------------------------------------------- */

//                                 Padding(
//                                   padding: EdgeInsets.only(left: 1.w),
//                                   child: Row(
//                                     children: [
//                                       Checkbox(
//                                         activeColor: AppColors.kblue,
//                                         value: invoiceDileveryaddressSame,
//                                         onChanged: (s) {
//                                           setState(() {
//                                             invoiceDileveryaddressSame =
//                                                 !invoiceDileveryaddressSame;
//                                           });
//                                           if (invoiceDileveryaddressSame) {
//                                             cartBloc.add(UpdateCartEvent({
//                                               'id_cart': widget.cartId,
//                                               'id_address_invoice':
//                                                   idAddressDelivery,
//                                             }));
//                                           }
//                                         },
//                                       ),
//                                       const Text(
//                                           "Invoice Address (Same as above)")
//                                     ],
//                                   ),
//                                 ),
//                                 invoiceDileveryaddressSame
//                                     ? const SizedBox()
//                                     : Padding(
//                                         padding: padding5,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text(
//                                               "Invoice Address",
//                                               style: sans12light,
//                                             ),
//                                             InkWell(
//                                               onTap: () {
//                                                 pushScreen(
//                                                   context,
//                                                   screen: AllAdressScreen(
//                                                     controller:
//                                                         widget.controller,
//                                                     fromCart: true,
//                                                     cartId: getstate
//                                                         .getCartModel
//                                                         .data!
//                                                         .cartDetails!
//                                                         .idCart
//                                                         .toString(),
//                                                     addressType: "Invoice",
//                                                   ),
//                                                 ).then((_) {
//                                                   cartBloc.add(GetCartEvent(
//                                                       getstate
//                                                           .getCartModel
//                                                           .data!
//                                                           .cartDetails!
//                                                           .idCart
//                                                           .toString(),
//                                                       widget.controller,
//                                                       context));
//                                                   addressesBloc.add(
//                                                     GetAddressList(context),
//                                                   );
//                                                 });
//                                               },
//                                               child: _isInvoiceAddressPresent
//                                                   ? Text(
//                                                       "Change Address",
//                                                       style: sans12.copyWith(
//                                                           color:
//                                                               AppColors.kblue),
//                                                     )
//                                                   : Text(
//                                                       "Select",
//                                                       style: sans12.copyWith(
//                                                           color:
//                                                               AppColors.kblue),
//                                                     ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),

//                                 invoiceDileveryaddressSame
//                                     ? const SizedBox()
//                                     : BlocBuilder<AddressesBloc,
//                                         AddressesBlocState>(
//                                         bloc: addressesBloc,
//                                         builder: (context, state) {
// // If the matching address is not null, use it.
//                                           // ...
//                                           if (state is AddressesBlocSuccess) {
//                                             Address? matchingAddress =
//                                                 findMatchingInvoiceAddress(
//                                                     getstate
//                                                         .getCartModel
//                                                         .data!
//                                                         .cartDetails!
//                                                         .idAddressInvoice
//                                                         .toString(),
//                                                     state.addressListModel.data!
//                                                         .address!);
//                                             return matchingAddress == null
//                                                 ? ListTile(
//                                                     onTap: () {
//                                                       pushScreen(context,
//                                                           screen:
//                                                               AllAdressScreen(
//                                                             controller: widget
//                                                                 .controller,
//                                                             fromCart: true,
//                                                             cartId: getstate
//                                                                 .getCartModel
//                                                                 .data!
//                                                                 .cartDetails!
//                                                                 .idCart
//                                                                 .toString(),
//                                                             addressType:
//                                                                 "Invoice",
//                                                           )).then((_) {
//                                                         cartBloc.add(GetCartEvent(
//                                                             getstate
//                                                                 .getCartModel
//                                                                 .data!
//                                                                 .cartDetails!
//                                                                 .idCart
//                                                                 .toString(),
//                                                             widget.controller,
//                                                             context));
//                                                         addressesBloc.add(
//                                                             GetAddressList(
//                                                                 context));
//                                                       });
//                                                     },
//                                                     title: Row(
//                                                       children: [
//                                                         Icon(
//                                                           Icons.location_on,
//                                                           color:
//                                                               AppColors.kgrey77,
//                                                           size: 18.sp,
//                                                         ),
//                                                         SizedBox(
//                                                           width: 3.w,
//                                                         ),
//                                                         Text(
//                                                           "Please Select Invoice Address",
//                                                           style: sans12light
//                                                               .copyWith(
//                                                                   color:
//                                                                       AppColors
//                                                                           .kred),
//                                                         ),
//                                                       ],
//                                                     ))
//                                                 : ListTile(
//                                                     leading: Icon(
//                                                       Icons.location_on,
//                                                       color: AppColors.kgrey77,
//                                                       size: 20.sp,
//                                                     ),
//                                                     title: Text(
//                                                       "${matchingAddress.address.toString()} \n${matchingAddress.emirate.toString()}",
//                                                       style: sans10light,
//                                                     ),
//                                                     subtitle: Padding(
//                                                       padding:
//                                                           EdgeInsets.fromLTRB(
//                                                               0, 2.h, 0, 0),
//                                                       child: matchingAddress
//                                                                   .phonenumber!
//                                                                   .isEmpty ||
//                                                               matchingAddress
//                                                                       .phonenumber
//                                                                       .toString() ==
//                                                                   ""
//                                                           ? Container()
//                                                           : Text(
//                                                               "+971 ${matchingAddress.phonenumber.toString()}",
//                                                               style:
//                                                                   sans10light,
//                                                             ),
//                                                     ),
//                                                   );
//                                           }
//                                           return const CircularProgressIndicator();
//                                         },
//                                       ),

//                                 Container(
//                                   color: AppColors.kprofileBackgroundColor,
//                                   width: 100.w,
//                                   height: 1.h,
//                                 ),
//                                 size1,
//                                 Padding(
//                                   padding: padding5,
//                                   child: Text(
//                                     "Your Shopping Cart",
//                                     style: sans12bold.copyWith(
//                                         color: AppColors.kgrey77),
//                                   ),
//                                 ),
//                                 size1,

//                                 getstate.getCartModel.data?.cartDetails != null
//                                     ? Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           for (int i = 0;
//                                               i <
//                                                   getstate
//                                                       .getCartModel
//                                                       .data!
//                                                       .cartDetails!
//                                                       .products!
//                                                       .length;
//                                               i++)
//                                             InkWell(
//                                               onTap: () {
//                                                 var body = {
//                                                   'id_product': getstate
//                                                       .getCartModel
//                                                       .data!
//                                                       .cartDetails!
//                                                       .products![i]
//                                                       .idProduct
//                                                       .toString(),
//                                                   'id_customization': getstate
//                                                       .getCartModel
//                                                       .data!
//                                                       .cartDetails!
//                                                       .products![i]
//                                                       .idCustomization
//                                                       .toString(),
//                                                 };
//                                                 pushScreen(
//                                                   context,
//                                                   withNavBar: true,
//                                                   screen: ProductDetailScreen(
//                                                       productID: getstate
//                                                           .getCartModel
//                                                           .data!
//                                                           .cartDetails!
//                                                           .products![i]
//                                                           .idProduct
//                                                           .toString(),
//                                                       body: body,
//                                                       controller:
//                                                           widget.controller),
//                                                 );
//                                               },
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 children: [
//                                                   size1,
//                                                   Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 5.w,
//                                                         right: 5.w,
//                                                         top: 0.h),
//                                                     child: Row(
//                                                       crossAxisAlignment:
//                                                           CrossAxisAlignment
//                                                               .start,
//                                                       children: [
//                                                         SizedBox(
//                                                           width: 20.w,
//                                                           child:
//                                                               CachedNetworkImage(
//                                                             imageUrl: getstate
//                                                                 .getCartModel
//                                                                 .data!
//                                                                 .cartDetails!
//                                                                 .products![i]
//                                                                 .image
//                                                                 .toString(),
//                                                             // height: 8.h,
//                                                             fit: BoxFit.fill,
//                                                             httpHeaders:
//                                                                 ApiHeaders
//                                                                     .apiHeaders,
//                                                             errorWidget:
//                                                                 (context, url,
//                                                                         error) =>
//                                                                     Image.asset(
//                                                               "assets/icons/no_photo_available.jpeg",
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         SizedBox(
//                                                           width: 2.w,
//                                                         ),
//                                                         Column(
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .start,
//                                                           children: [
//                                                             SizedBox(
//                                                               width: 60.w,
//                                                               child: Text(
//                                                                 // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
//                                                                 getstate
//                                                                     .getCartModel
//                                                                     .data!
//                                                                     .cartDetails!
//                                                                     .products![
//                                                                         i]
//                                                                     .name
//                                                                     .toString(),
//                                                                 style:
//                                                                     sans12light,
//                                                                 maxLines: 2,
//                                                               ),
//                                                             ),
//                                                             size1,
//                                                             getstate
//                                                                         .getCartModel
//                                                                         .data!
//                                                                         .cartDetails!
//                                                                         .products![
//                                                                             i]
//                                                                         .inStock ??
//                                                                     false
//                                                                 ? const SizedBox()
//                                                                 : SizedBox(
//                                                                     width: 60.w,
//                                                                     child: Text(
//                                                                       // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
//                                                                       "Out of stock",
//                                                                       style: sans12bold.copyWith(
//                                                                           color:
//                                                                               AppColors.kred),
//                                                                       maxLines:
//                                                                           2,
//                                                                     ),
//                                                                   ),
//                                                             size1,
//                                                             SizedBox(
//                                                               width: 55.w,
//                                                               child: Text(
//                                                                 "${getstate.getCartModel.data!.cartDetails!.products![i].price}",
//                                                                 style:
//                                                                     sans12bold,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   size3,
//                                                   Container(
//                                                     color: AppColors
//                                                         .kprofileBackgroundColor,
//                                                     width: 100.w,
//                                                     height: 1.h,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),

//                                           /* -------------------------------------------------------------------------- */
//                                           /*                                pAYMENT CARD                                */
//                                           /* -------------------------------------------------------------------------- */

//                                           Container(
//                                             alignment: Alignment.center,
//                                             color: AppColors
//                                                 .kprofileBackgroundColor,
//                                             width: 100.w,
//                                             height: 1.h,
//                                           ),
//                                           /* -------------------------------------------------------------------------- */
//                                           /*                                Addresses CARD                                */
//                                           /* -------------------------------------------------------------------------- */

//                                           BlocConsumer<CartBloc, CartState>(
//                                               bloc: addressBloc,
//                                               buildWhen: (previous, current) {
//                                                 return current
//                                                         is DelieveryAddressSuccess
//                                                     ? true
//                                                     : false;
//                                               },
//                                               listener: (context, state) {
//                                                 if (state
//                                                     is UpdateCartSuccess) {
//                                                   paymentValue = '...';
//                                                 }
//                                               },
//                                               builder: (context, addressState) {
//                                                 if (addressState
//                                                     is DelieveryAddressSuccess) {
//                                                   return Column(children: [
//                                                     Container(
//                                                       color: AppColors.kwhite,
//                                                       child: Column(children: [
//                                                         Padding(
//                                                           padding: EdgeInsets
//                                                               .fromLTRB(
//                                                                   2.w, 0, 0, 0),
//                                                           child: ListTile(
//                                                             title: Text(
//                                                               "Delivery Method",
//                                                               style: sans12bold
//                                                                   .copyWith(
//                                                                       color: AppColors
//                                                                           .kgrey77),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         for (int k = 0;
//                                                             k <
//                                                                 addressState
//                                                                     .deliveryOptionListModel
//                                                                     .data!
//                                                                     .carriers!
//                                                                     .length;
//                                                             k++)
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     left: 5.w,
//                                                                     right: 5.w,
//                                                                     bottom:
//                                                                         1.h),
//                                                             child: Container(
//                                                               decoration: BoxDecoration(
//                                                                   color: AppColors
//                                                                       .kwhite,
//                                                                   border: Border
//                                                                       .all(),
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               10)),
//                                                               child:
//                                                                   BlocListener<
//                                                                       CartBloc,
//                                                                       CartState>(
//                                                                 bloc: cartBloc,
//                                                                 listener: (context,
//                                                                     updatestate) {
//                                                                   if (updatestate
//                                                                       is GetCartSuccess) {
//                                                                     addressBloc
//                                                                         .add(
//                                                                       GetDeliveryAddressListEvent(getstate
//                                                                           .getCartModel
//                                                                           .data!
//                                                                           .cartDetails!
//                                                                           .idCart
//                                                                           .toString()),
//                                                                     );
//                                                                   }
//                                                                   if (updatestate
//                                                                       is UpdateCartSuccess) {
//                                                                     cartBloc
//                                                                         .add(
//                                                                       GetCartEvent(
//                                                                           widget.fromReOrder
//                                                                               ? widget.cartId
//                                                                               : sharedPreferencesService.getString('cart_Id').toString(),
//                                                                           widget.controller,
//                                                                           context),
//                                                                     );

//                                                                     paymentBloc.add(GetPaymentListEvent(getstate
//                                                                         .getCartModel
//                                                                         .data!
//                                                                         .cartDetails!
//                                                                         .idCart
//                                                                         .toString()));
//                                                                   }
//                                                                   if (updatestate
//                                                                       is UpdateCartError) {
//                                                                     ScaffoldMessenger.of(
//                                                                             context)
//                                                                         .clearSnackBars();
//                                                                     ShowSnackBar.showSnackBar(
//                                                                         context,
//                                                                         updatestate
//                                                                             .error,
//                                                                         error:
//                                                                             true);
//                                                                     cartBloc
//                                                                         .add(
//                                                                       GetCartEvent(
//                                                                           widget.fromReOrder
//                                                                               ? widget.cartId
//                                                                               : sharedPreferencesService.getString('cart_Id').toString(),
//                                                                           widget.controller,
//                                                                           context),
//                                                                     );
//                                                                   }
//                                                                 },
//                                                                 child: ListTile(
//                                                                   onTap: () {
//                                                                     setState(
//                                                                         () {
//                                                                       _isLoading =
//                                                                           true;
//                                                                       paymentValue =
//                                                                           "...";
//                                                                       carrierValue = addressState
//                                                                           .deliveryOptionListModel
//                                                                           .data!
//                                                                           .carriers![
//                                                                               k]
//                                                                           .idCarrier
//                                                                           .toString();
//                                                                     });
//                                                                     cartBloc
//                                                                         .add(
//                                                                       UpdateCartEvent({
//                                                                         'id_cart': getstate
//                                                                             .getCartModel
//                                                                             .data!
//                                                                             .cartDetails!
//                                                                             .idCart
//                                                                             .toString(),
//                                                                         'id_carrier': addressState
//                                                                             .deliveryOptionListModel
//                                                                             .data!
//                                                                             .carriers![k]
//                                                                             .idCarrier
//                                                                             .toString(),
//                                                                       }),
//                                                                     );
//                                                                   },
//                                                                   leading:
//                                                                       Radio(
//                                                                     activeColor:
//                                                                         AppColors
//                                                                             .kblue,
//                                                                     onChanged:
//                                                                         (s) {
//                                                                       setState(
//                                                                           () {
//                                                                         _isLoading =
//                                                                             true;
//                                                                         paymentValue =
//                                                                             "...";
//                                                                         carrierValue = addressState
//                                                                             .deliveryOptionListModel
//                                                                             .data!
//                                                                             .carriers![k]
//                                                                             .idCarrier
//                                                                             .toString();
//                                                                         cartBloc
//                                                                             .add(
//                                                                           UpdateCartEvent({
//                                                                             'id_cart':
//                                                                                 getstate.getCartModel.data!.cartDetails!.idCart.toString(),
//                                                                             'id_carrier':
//                                                                                 addressState.deliveryOptionListModel.data!.carriers![k].idCarrier.toString(),
//                                                                           }),
//                                                                         );
//                                                                       });
//                                                                     },
//                                                                     groupValue:
//                                                                         carrierValue,
//                                                                     value: addressState
//                                                                         .deliveryOptionListModel
//                                                                         .data!
//                                                                         .carriers![
//                                                                             k]
//                                                                         .idCarrier
//                                                                         .toString(),
//                                                                   ),
//                                                                   title: Column(
//                                                                     crossAxisAlignment:
//                                                                         CrossAxisAlignment
//                                                                             .start,
//                                                                     children: [
//                                                                       Text(
//                                                                         addressState
//                                                                             .deliveryOptionListModel
//                                                                             .data!
//                                                                             .carriers![k]
//                                                                             .name
//                                                                             .toString(),
//                                                                         style: sans10light.copyWith(
//                                                                             fontWeight:
//                                                                                 FontWeight.bold),
//                                                                       ),
//                                                                       Row(
//                                                                         children: [
//                                                                           Expanded(
//                                                                             flex:
//                                                                                 15,
//                                                                             child:
//                                                                                 Text(
//                                                                               addressState.deliveryOptionListModel.data!.carriers![k].delayText.toString(),
//                                                                               style: TextStyle(
//                                                                                 fontSize: 9.sp,
//                                                                                 color: Colors.grey,
//                                                                               ),
//                                                                             ),
//                                                                           ),
//                                                                           const Spacer(),
//                                                                           Padding(
//                                                                             padding: EdgeInsets.fromLTRB(
//                                                                                 0,
//                                                                                 0,
//                                                                                 2.w,
//                                                                                 0),
//                                                                             child:
//                                                                                 RichText(
//                                                                               text: TextSpan(
//                                                                                 style: sans11.copyWith(
//                                                                                   color: AppColors.kgrey77,
//                                                                                 ),
//                                                                                 children: <TextSpan>[
//                                                                                   TextSpan(
//                                                                                     text: addressState.deliveryOptionListModel.data!.carriers![k].price.toString(),
//                                                                                     style: sans9.copyWith(
//                                                                                       color: AppColors.kgrey,
//                                                                                       fontWeight: FontWeight.bold,
//                                                                                     ),
//                                                                                   ),
//                                                                                   addressState.deliveryOptionListModel.data!.carriers![k].price.toString() == "AED 0.00" || addressState.deliveryOptionListModel.data!.carriers![k].price.toString() == "AED 0" || addressState.deliveryOptionListModel.data!.carriers![k].price.toString() == "AED 0.00" || addressState.deliveryOptionListModel.data!.carriers![k].price.toString() == "AED 0"
//                                                                                       ? const TextSpan(text: '')
//                                                                                       : TextSpan(
//                                                                                           text: " (tax incl)",
//                                                                                           style: TextStyle(color: AppColors.kgrey.withOpacity(0.8), fontSize: 8.sp),
//                                                                                         ),
//                                                                                 ],
//                                                                               ),
//                                                                             ),
//                                                                           ),
//                                                                         ],
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                   contentPadding:
//                                                                       const EdgeInsets
//                                                                           .all(
//                                                                           0),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                       ]),
//                                                     ),
//                                                     size3,
//                                                   ]);
//                                                 }

//                                                 return const SizedBox();
//                                               }),
//                                           BlocBuilder<CartBloc, CartState>(
//                                               bloc: paymentBloc,
//                                               buildWhen: (previous, current) {
//                                                 return current
//                                                         is GetPaymentListSuccess
//                                                     ? true
//                                                     : false;
//                                               },
//                                               builder: (context, paymentstate) {
//                                                 if (paymentstate
//                                                     is UpdateCartLoading) {
//                                                   paymentBloc.cartApi
//                                                           .paymentOptionListModel =
//                                                       PaymentOptionListModel();
//                                                   setState(() {
//                                                     paymentValue = "...";
//                                                     carrierValue = '1';
//                                                   });
//                                                   // return const LinearProgressIndicator();
//                                                 } else if (paymentstate
//                                                     is GetPaymentListSuccess) {
//                                                   return Column(children: [
//                                                     Padding(
//                                                       padding: padding5,
//                                                       child: Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Padding(
//                                                             padding: EdgeInsets
//                                                                 .fromLTRB(2.w,
//                                                                     0, 0, 0),
//                                                             child: Text(
//                                                               "Payment Method",
//                                                               style: sans12bold
//                                                                   .copyWith(
//                                                                       color: AppColors
//                                                                           .kgrey77),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     size2,
//                                                     for (int k = 0;
//                                                         k <
//                                                             paymentstate
//                                                                 .paymentOptionListModel
//                                                                 .data!
//                                                                 .paymentMethods!
//                                                                 .length;
//                                                         k++)
//                                                       Padding(
//                                                         padding: padding5,
//                                                         child: Column(
//                                                           children: [
//                                                             Container(
//                                                               decoration: BoxDecoration(
//                                                                   color: AppColors
//                                                                       .kwhite,
//                                                                   border: Border
//                                                                       .all(),
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               10)),
//                                                               child: ListTile(
//                                                                 onTap: () {
//                                                                   setState(() {
//                                                                     paymentValue = paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .moduleName
//                                                                         .toString();

//                                                                     encValue = paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .paymentInfo!
//                                                                         .encryptedData
//                                                                         .toString();
//                                                                     accessCode = paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .paymentInfo!
//                                                                         .accessCode
//                                                                         .toString();

//                                                                     paymentUrl = paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .paymentInfo!
//                                                                         .action
//                                                                         .toString();
//                                                                   });
//                                                                 },
//                                                                 leading: Radio(
//                                                                   activeColor:
//                                                                       AppColors
//                                                                           .kblue,
//                                                                   onChanged:
//                                                                       (value) {
//                                                                     setState(
//                                                                         () {
//                                                                       paymentValue = paymentstate
//                                                                           .paymentOptionListModel
//                                                                           .data!
//                                                                           .paymentMethods![
//                                                                               k]
//                                                                           .moduleName
//                                                                           .toString();

//                                                                       encValue = paymentstate
//                                                                           .paymentOptionListModel
//                                                                           .data!
//                                                                           .paymentMethods![
//                                                                               k]
//                                                                           .paymentInfo!
//                                                                           .encryptedData
//                                                                           .toString();
//                                                                       accessCode = paymentstate
//                                                                           .paymentOptionListModel
//                                                                           .data!
//                                                                           .paymentMethods![
//                                                                               k]
//                                                                           .paymentInfo!
//                                                                           .accessCode
//                                                                           .toString();

//                                                                       paymentUrl = paymentstate
//                                                                           .paymentOptionListModel
//                                                                           .data!
//                                                                           .paymentMethods![
//                                                                               k]
//                                                                           .paymentInfo!
//                                                                           .action
//                                                                           .toString();
//                                                                     });
//                                                                   },
//                                                                   groupValue:
//                                                                       paymentValue,
//                                                                   value: paymentstate
//                                                                       .paymentOptionListModel
//                                                                       .data!
//                                                                       .paymentMethods![
//                                                                           k]
//                                                                       .moduleName
//                                                                       .toString(),
//                                                                 ),
//                                                                 title: Text(
//                                                                   paymentstate
//                                                                       .paymentOptionListModel
//                                                                       .data!
//                                                                       .paymentMethods![
//                                                                           k]
//                                                                       .displayName
//                                                                       .toString(),
//                                                                   style:
//                                                                       sans10light,
//                                                                 ),
//                                                                 subtitle: Text(
//                                                                     paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .additionalInformation
//                                                                         .toString(),
//                                                                     style: TextStyle(
//                                                                         fontSize: 8
//                                                                             .sp,
//                                                                         color: const Color(
//                                                                             0xffEE9714))),
//                                                                 trailing: paymentstate
//                                                                         .paymentOptionListModel
//                                                                         .data!
//                                                                         .paymentMethods![
//                                                                             k]
//                                                                         .displayName
//                                                                         .toString()
//                                                                         .contains(
//                                                                             'Cash')
//                                                                     ? Image
//                                                                         .asset(
//                                                                         "assets/iconsuo/payment_icon2.png",
//                                                                         height:
//                                                                             3.h,
//                                                                       )
//                                                                     : Image
//                                                                         .asset(
//                                                                         "assets/iconsuo/payment_icon1.png",
//                                                                         height:
//                                                                             3.h,
//                                                                       ),
//                                                               ),
//                                                             ),
//                                                             size2,
//                                                           ],
//                                                         ),
//                                                       ),
//                                                   ]);
//                                                 }
//                                                 return const SizedBox();
//                                               }),
//                                           Container(
//                                             alignment: Alignment.center,
//                                             color: AppColors
//                                                 .kprofileBackgroundColor,
//                                             width: 100.w,
//                                             height: 4.h,
//                                           ),
//                                           /* -------------------------------------------------------------------------- */
//                                           /*                                    COUPON                                     */
//                                           /* -------------------------------------------------------------------------- */
//                                           BlocListener<CouponBloc, CouponState>(
//                                             bloc: couponBloc,
//                                             listener: (context, cstate) {
//                                               if (cstate
//                                                   is CouponApplySuccess) {
//                                                 cartBloc.add(GetCartEvent(
//                                                     widget.fromReOrder
//                                                         ? widget.cartId
//                                                         : sharedPreferencesService
//                                                             .getString(
//                                                                 'cart_Id')
//                                                             .toString(),
//                                                     widget.controller,
//                                                     context));
//                                               } else if (cstate
//                                                   is CouponRemoveSuccess) {
//                                                 cartBloc.add(GetCartEvent(
//                                                     widget.fromReOrder
//                                                         ? widget.cartId
//                                                         : sharedPreferencesService
//                                                             .getString(
//                                                                 'cart_Id')
//                                                             .toString(),
//                                                     widget.controller,
//                                                     context));
//                                               } else if (cstate
//                                                   is CouponError) {
//                                                 ScaffoldMessenger.of(context)
//                                                     .clearSnackBars();
//                                                 ShowSnackBar.showSnackBar(
//                                                     context, cstate.Error);
//                                               }
//                                             },
//                                             child: Container(
//                                               width: 100.w,
//                                               padding: padding5,
//                                               color: AppColors
//                                                   .kprofileBackgroundColor,
//                                               child: Column(
//                                                 children: [
//                                                   getstate
//                                                           .getCartModel
//                                                           .data!
//                                                           .cartDetails!
//                                                           .cartRule!
//                                                           .isEmpty
//                                                       ? Card(
//                                                           child: Column(
//                                                               children: [
//                                                                 Container(
//                                                                   color: AppColors
//                                                                       .kwhite,
//                                                                   child: Column(
//                                                                       children: [
//                                                                         Padding(
//                                                                           padding: EdgeInsets.fromLTRB(
//                                                                               2.w,
//                                                                               0,
//                                                                               0,
//                                                                               0),
//                                                                           child:
//                                                                               Row(
//                                                                             children: [
//                                                                               SizedBox(
//                                                                                 width: 70.w,
//                                                                                 child: TextFormField(
//                                                                                   controller: couponController,
//                                                                                   decoration: InputDecoration(
//                                                                                     hintText: "Enter Coupon Code",
//                                                                                     hintStyle: sans12light.copyWith(color: AppColors.kgrey.withOpacity(0.5)),
//                                                                                     isDense: true,
//                                                                                     border: const OutlineInputBorder(borderSide: BorderSide.none),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                               InkWell(
//                                                                                 onTap: () {
//                                                                                   FocusScope.of(context).unfocus();
//                                                                                   couponBloc.add(ApplyCouponEvent({
//                                                                                     'id_cart': getstate.getCartModel.data!.cartDetails!.idCart.toString(),
//                                                                                     'coupon_code': couponController.text,
//                                                                                   }));
//                                                                                   couponController.clear();
//                                                                                 },
//                                                                                 child: Text(
//                                                                                   "Apply",
//                                                                                   style: sans12bold.copyWith(color: AppColors.kblue),
//                                                                                 ),
//                                                                               )
//                                                                             ],
//                                                                           ),
//                                                                         ),
//                                                                         const Divider(),
//                                                                         ListTile(
//                                                                           onTap:
//                                                                               () {
//                                                                             voucherBloc.add(GetVoucherList());
//                                                                             showModalBottomSheet<void>(
//                                                                                 backgroundColor: AppColors.kwhite,
//                                                                                 context: context,
//                                                                                 builder: (BuildContext context) {
//                                                                                   return Column(
//                                                                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                     children: [
//                                                                                       size5,
//                                                                                       Container(
//                                                                                         color: AppColors.kprofileBackgroundColor,
//                                                                                         width: 100.w,
//                                                                                         height: 4.h,
//                                                                                         child: Center(
//                                                                                           child: Text(
//                                                                                             "Vouchers",
//                                                                                             style: sans12bold,
//                                                                                           ),
//                                                                                         ),
//                                                                                       ),
//                                                                                       Expanded(
//                                                                                         // height: 70.h,
//                                                                                         child: SingleChildScrollView(
//                                                                                           child: Column(
//                                                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                             children: [
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Text(
//                                                                                                   "Coupon Codes",
//                                                                                                   style: sans12bold,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size2,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Divider(
//                                                                                                   color: AppColors.kprofileBackgroundColor,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               BlocBuilder<VoucherBloc, VoucherState>(
//                                                                                                 bloc: voucherBloc,
//                                                                                                 builder: (context, state) {
//                                                                                                   if (state is VoucherLoading) {
//                                                                                                     return const Center(child: CircularProgressIndicator());
//                                                                                                   } else if (state is GetVoucherError) {
//                                                                                                     return SizedBox(
//                                                                                                       height: 7.h,
//                                                                                                       child: Center(
//                                                                                                         child: Text(
//                                                                                                           AppStrings().noVoucherAvailable,
//                                                                                                           style: TextStyle(
//                                                                                                             color: AppColors.kgrey77,
//                                                                                                             fontSize: 12.sp,
//                                                                                                             fontFamily: 'Calibri',
//                                                                                                           ),
//                                                                                                         ),
//                                                                                                       ),
//                                                                                                     );
//                                                                                                   } else if (state is GetVoucherListSuccess) {
//                                                                                                     log("length is ${state.voucherListModel.data!.discountList!.length}");
//                                                                                                     return state.voucherListModel.data!.discountList!.isEmpty
//                                                                                                         ? SizedBox(
//                                                                                                             height: 7.h,
//                                                                                                             child: Center(
//                                                                                                               child: Text(
//                                                                                                                 AppStrings().noVoucherAvailable,
//                                                                                                                 style: TextStyle(
//                                                                                                                   color: AppColors.kgrey77,
//                                                                                                                   fontSize: 12.sp,
//                                                                                                                   fontFamily: 'Calibri',
//                                                                                                                 ),
//                                                                                                               ),
//                                                                                                             ),
//                                                                                                           )
//                                                                                                         : Column(
//                                                                                                             children: [
//                                                                                                               for (int i = 0; i < state.voucherListModel.data!.discountList!.length; i++)
//                                                                                                                 VoucherWidget(
//                                                                                                                   name: state.voucherListModel.data!.discountList![i].name.toString(),
//                                                                                                                   code: state.voucherListModel.data!.discountList![i].code.toString(),
//                                                                                                                   condition: state.voucherListModel.data!.discountList![i].voucherMinimal.toString(),
//                                                                                                                   date: state.voucherListModel.data!.discountList![i].voucherDate.toString(),
//                                                                                                                 )
//                                                                                                             ],
//                                                                                                           );
//                                                                                                     // }
//                                                                                                   }
//                                                                                                   return const SizedBox();
//                                                                                                 },
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Container(
//                                                                                                 color: AppColors.kprofileBackgroundColor,
//                                                                                                 width: 100.w,
//                                                                                                 height: 4.h,
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Text(
//                                                                                                   "Bank Offers",
//                                                                                                   style: sans12bold,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: ClipRRect(
//                                                                                                   borderRadius: BorderRadius.circular(15),
//                                                                                                   child: Image.asset('assets/iconsuo/adcb.png'),
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: ClipRRect(
//                                                                                                   borderRadius: BorderRadius.circular(15),
//                                                                                                   child: Image.asset('assets/iconsuo/liv.png'),
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size12,
//                                                                                             ],
//                                                                                           ),
//                                                                                         ),
//                                                                                       ),
//                                                                                     ],
//                                                                                   );
//                                                                                 });
//                                                                             // nextScreen(
//                                                                             //     context,
//                                                                             //     const VouchersScreen());
//                                                                           },
//                                                                           leading:
//                                                                               Image.asset(
//                                                                             Appimages.coupon_logo,
//                                                                             height:
//                                                                                 20.sp,
//                                                                           ),
//                                                                           title:
//                                                                               Text(
//                                                                             "View available Offers",
//                                                                             style:
//                                                                                 sans12light.copyWith(fontWeight: FontWeight.w700, color: AppColors.kblue),
//                                                                           ),
//                                                                           trailing:
//                                                                               Icon(
//                                                                             size:
//                                                                                 2.h,
//                                                                             Icons.arrow_forward_ios,
//                                                                             color:
//                                                                                 AppColors.kblue,
//                                                                           ),
//                                                                         ),
//                                                                       ]),
//                                                                 ),
//                                                               ]),
//                                                         )
//                                                       : Card(
//                                                           child: Column(
//                                                               children: [
//                                                                 Container(
//                                                                   color: AppColors
//                                                                       .kwhite,
//                                                                   child: Column(
//                                                                       children: [
//                                                                         ListTile(
//                                                                           title:
//                                                                               Row(
//                                                                             children: [
//                                                                               Flexible(
//                                                                                 child: Text(
//                                                                                   getstate.getCartModel.data!.cartDetails!.cartRule![0].code.toString(),
//                                                                                   style: TextStyle(fontFamily: 'Calibri', fontSize: 12.sp, fontWeight: FontWeight.w700, color: AppColors.kred),
//                                                                                 ),
//                                                                               ),
//                                                                               SizedBox(
//                                                                                 width: 3.w,
//                                                                               ),
//                                                                               CircleAvatar(
//                                                                                 backgroundColor: AppColors.kred,
//                                                                                 radius: 10.sp,
//                                                                                 child: Icon(
//                                                                                   size: 10.sp,
//                                                                                   Icons.done,
//                                                                                   color: AppColors.kwhite,
//                                                                                 ),
//                                                                               )
//                                                                             ],
//                                                                           ),
//                                                                           trailing:
//                                                                               InkWell(
//                                                                             onTap:
//                                                                                 () {
//                                                                               couponBloc.add(RemoveCouponEvent({
//                                                                                 'id_cart': getstate.getCartModel.data!.cartDetails!.idCart.toString(),
//                                                                                 'id_cart_rule': getstate.getCartModel.data!.cartDetails!.cartRule![0].idCartRule.toString(),
//                                                                               }));
//                                                                             },
//                                                                             child:
//                                                                                 Text(
//                                                                               "Remove",
//                                                                               style: sans12bold.copyWith(color: AppColors.kred),
//                                                                             ),
//                                                                           ),
//                                                                         ),
//                                                                         const Divider(),
//                                                                         ListTile(
//                                                                           onTap:
//                                                                               () {
//                                                                             voucherBloc.add(GetVoucherList());
//                                                                             showModalBottomSheet<void>(
//                                                                                 backgroundColor: AppColors.kwhite,
//                                                                                 context: context,
//                                                                                 builder: (BuildContext context) {
//                                                                                   return Column(
//                                                                                     children: [
//                                                                                       size5,
//                                                                                       Container(
//                                                                                         color: AppColors.kprofileBackgroundColor,
//                                                                                         width: 100.w,
//                                                                                         height: 4.h,
//                                                                                         child: Center(
//                                                                                           child: Text(
//                                                                                             "Vouchers",
//                                                                                             style: sans12bold,
//                                                                                           ),
//                                                                                         ),
//                                                                                       ),
//                                                                                       Expanded(
//                                                                                         child: SingleChildScrollView(
//                                                                                           child: Column(
//                                                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                             children: [
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Text(
//                                                                                                   "Coupon Codes",
//                                                                                                   style: sans12bold,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size2,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Divider(
//                                                                                                   color: AppColors.kprofileBackgroundColor,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               BlocBuilder<VoucherBloc, VoucherState>(
//                                                                                                 bloc: voucherBloc,
//                                                                                                 builder: (context, state) {
//                                                                                                   if (state is GetVoucherError) {
//                                                                                                     return const CircularProgressIndicator();
//                                                                                                   } else if (state is GetVoucherError) {
//                                                                                                     return SizedBox(
//                                                                                                       height: 7.h,
//                                                                                                       child: Center(
//                                                                                                         child: Text(
//                                                                                                           AppStrings().noVoucherAvailable,
//                                                                                                           style: TextStyle(
//                                                                                                             color: AppColors.kgrey77,
//                                                                                                             fontSize: 12.sp,
//                                                                                                             fontFamily: 'Calibri',
//                                                                                                           ),
//                                                                                                         ),
//                                                                                                       ),
//                                                                                                     );
//                                                                                                   } else if (state is GetVoucherListSuccess) {
//                                                                                                     log("length is ${state.voucherListModel.data!.discountList!.length}");
//                                                                                                     return state.voucherListModel.data!.discountList!.isEmpty
//                                                                                                         ? SizedBox(
//                                                                                                             height: 7.h,
//                                                                                                             child: Center(
//                                                                                                               child: Text(
//                                                                                                                 AppStrings().noVoucherAvailable,
//                                                                                                                 style: TextStyle(
//                                                                                                                   color: AppColors.kgrey77,
//                                                                                                                   fontSize: 12.sp,
//                                                                                                                   fontFamily: 'Calibri',
//                                                                                                                 ),
//                                                                                                               ),
//                                                                                                             ),
//                                                                                                           )
//                                                                                                         : Column(
//                                                                                                             children: [
//                                                                                                               for (int i = 0; i < state.voucherListModel.data!.discountList!.length; i++)
//                                                                                                                 VoucherWidget(
//                                                                                                                   name: state.voucherListModel.data!.discountList![i].name.toString(),
//                                                                                                                   code: state.voucherListModel.data!.discountList![i].code.toString(),
//                                                                                                                   condition: state.voucherListModel.data!.discountList![i].voucherMinimal.toString(),
//                                                                                                                   date: state.voucherListModel.data!.discountList![i].voucherDate.toString(),
//                                                                                                                 )
//                                                                                                             ],
//                                                                                                           );
//                                                                                                     // }
//                                                                                                   }
//                                                                                                   return const SizedBox();
//                                                                                                 },
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Container(
//                                                                                                 color: AppColors.kprofileBackgroundColor,
//                                                                                                 width: 100.w,
//                                                                                                 height: 4.h,
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: Text(
//                                                                                                   "Bank Offers",
//                                                                                                   style: sans12bold,
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: ClipRRect(
//                                                                                                   borderRadius: BorderRadius.circular(15),
//                                                                                                   child: Image.asset('assets/iconsuo/adcb.png'),
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size3,
//                                                                                               Padding(
//                                                                                                 padding: padding5,
//                                                                                                 child: ClipRRect(
//                                                                                                   borderRadius: BorderRadius.circular(15),
//                                                                                                   child: Image.asset('assets/iconsuo/liv.png'),
//                                                                                                 ),
//                                                                                               ),
//                                                                                               size12,
//                                                                                             ],
//                                                                                           ),
//                                                                                         ),
//                                                                                       ),
//                                                                                     ],
//                                                                                   );
//                                                                                 });
//                                                                           },
//                                                                           leading:
//                                                                               Image.asset(
//                                                                             Appimages.coupon_logo,
//                                                                             height:
//                                                                                 20.sp,
//                                                                           ),
//                                                                           title:
//                                                                               Text(
//                                                                             "View Available Offers",
//                                                                             style:
//                                                                                 sans12light.copyWith(fontWeight: FontWeight.w700, color: AppColors.kblue),
//                                                                           ),
//                                                                           trailing:
//                                                                               Icon(
//                                                                             size:
//                                                                                 10.sp,
//                                                                             Icons.arrow_forward_ios,
//                                                                             color:
//                                                                                 AppColors.kblue,
//                                                                           ),
//                                                                         ),
//                                                                       ]),
//                                                                 ),
//                                                               ]),
//                                                         ),
//                                                   size2,
//                                                   Card(
//                                                     child: Column(children: [
//                                                       Container(
//                                                         color: AppColors.kwhite,
//                                                         child:
//                                                             Column(children: [
//                                                           ListTile(
//                                                             title: Text(
//                                                               "SubTotal",
//                                                               style:
//                                                                   sans10light,
//                                                             ),
//                                                             trailing: Text(
//                                                               getstate
//                                                                       .getCartModel
//                                                                       .data
//                                                                       ?.cartDetails
//                                                                       ?.subTotal
//                                                                       .toString() ??
//                                                                   "0",
//                                                               style: sans12bold,
//                                                             ),
//                                                           ),
//                                                           ListTile(
//                                                             title: Text(
//                                                               "Shipping & Handling Cost",
//                                                               style:
//                                                                   sans10light,
//                                                             ),
//                                                             trailing: Text(
//                                                               getstate
//                                                                       .getCartModel
//                                                                       .data
//                                                                       ?.cartDetails
//                                                                       ?.shippingPrice
//                                                                       .toString() ??
//                                                                   "0",
//                                                               style: sans12bold,
//                                                             ),
//                                                           ),
//                                                           ListTile(
//                                                             title: Text(
//                                                               "Payment Fee ",
//                                                               style:
//                                                                   sans10light,
//                                                             ),
//                                                             trailing: Text(
//                                                               getstate
//                                                                       .getCartModel
//                                                                       .data
//                                                                       ?.cartDetails
//                                                                       ?.shippingPrice
//                                                                       .toString() ??
//                                                                   "0",
//                                                               style: sans12bold,
//                                                             ),
//                                                           ),
//                                                           getstate
//                                                                   .getCartModel
//                                                                   .data!
//                                                                   .cartDetails!
//                                                                   .cartRule!
//                                                                   .isNotEmpty
//                                                               ? ListTile(
//                                                                   title: Text(
//                                                                       "Coupon Applied",
//                                                                       style: sans12bold
//                                                                           .copyWith(
//                                                                         color: AppColors
//                                                                             .couponBlue,
//                                                                       )),
//                                                                   trailing: Text(
//                                                                       getstate
//                                                                               .getCartModel
//                                                                               .data
//                                                                               ?.cartDetails
//                                                                               ?.discountAmount
//                                                                               .toString() ??
//                                                                           "0",
//                                                                       style: sans12bold
//                                                                           .copyWith(
//                                                                         color: AppColors
//                                                                             .couponBlue,
//                                                                       )),
//                                                                 )
//                                                               : const SizedBox(),
//                                                           const Divider(),
//                                                           ListTile(
//                                                             title: Text(
//                                                               "Total",
//                                                               style:
//                                                                   sans10light,
//                                                             ),
//                                                             trailing: Text(
//                                                               getstate
//                                                                       .getCartModel
//                                                                       .data
//                                                                       ?.cartDetails
//                                                                       ?.totalPrice
//                                                                       .toString() ??
//                                                                   "0",
//                                                               style: sans12bold,
//                                                             ),
//                                                           ),
//                                                         ]),
//                                                       )
//                                                     ]),
//                                                   ),
//                                                 ],
//                                               ),
//                                               // }),
//                                             ),
//                                           ),
//                                           Container(
//                                             alignment: Alignment.center,
//                                             color: AppColors
//                                                 .kprofileBackgroundColor,
//                                             width: 100.w,
//                                             height: 3.h,
//                                           ),
//                                           size1,
//                                           Padding(
//                                             padding: padding5,
//                                             child: Text(
//                                               "Add Instructions",
//                                               style: sans12bold.copyWith(
//                                                   color: AppColors.kgrey77),
//                                             ),
//                                           ),
//                                           size1,
//                                           Container(
//                                             padding: padding5,
//                                             color: Colors.white,
//                                             child: Card(
//                                               elevation: 5,
//                                               color: AppColors.kwhite,
//                                               surfaceTintColor:
//                                                   AppColors.kwhite,
//                                               child: TextField(
//                                                   controller:
//                                                       instructionController,
//                                                   decoration: InputDecoration(
//                                                       contentPadding:
//                                                           const EdgeInsets.all(
//                                                               10),
//                                                       hintText:
//                                                           "Add Instructions to your Order",
//                                                       hintStyle: TextStyle(
//                                                           fontWeight:
//                                                               FontWeight.w300,
//                                                           fontFamily: 'Calibri',
//                                                           fontSize: 10.sp),
//                                                       // helperStyle:
//                                                       //     sans11.copyWith(
//                                                       //         color: AppColors
//                                                       //             .klightgrey),
//                                                       border: InputBorder.none,
//                                                       fillColor:
//                                                           AppColors.kwhite),
//                                                   maxLines: 3),
//                                             ),
//                                           ),
//                                           size2,
//                                           Padding(
//                                             padding: EdgeInsets.fromLTRB(
//                                                 2.w, 0, 0, 0),
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Checkbox(

//                                                     // checkColor: AppColors.kBlueDarkColor,
//                                                     // fillColor: MaterialStateProperty.all(Colors.white),
//                                                     activeColor:
//                                                         AppColors.kblue,
//                                                     value: checkBoxVal,
//                                                     onChanged: (d) {
//                                                       setState(() {
//                                                         checkBoxVal =
//                                                             !checkBoxVal;
//                                                       });
//                                                     }),
//                                                 SizedBox(
//                                                   width: 80.w,
//                                                   child: RichText(
//                                                     text: TextSpan(
//                                                       text: "I agree to the ",
//                                                       style: sans10.copyWith(
//                                                         color:
//                                                             AppColors.kgrey77,
//                                                       ),
//                                                       children: <TextSpan>[
//                                                         TextSpan(
//                                                             text:
//                                                                 'terms of service',
//                                                             recognizer:
//                                                                 TapGestureRecognizer()
//                                                                   ..onTap = () {
//                                                                     _launchUrl(
//                                                                         "${baseUrl}cms&id=3");
//                                                                   },
//                                                             style: sans10.copyWith(
//                                                                 color: AppColors
//                                                                     .kblue)),
//                                                         TextSpan(
//                                                           text:
//                                                               ' and will adhere to them unconditionally and understand the action I’m about to perform. ',
//                                                           style:
//                                                               sans10.copyWith(
//                                                             color: AppColors
//                                                                 .kgrey77,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           size2,
//                                         ],
//                                       )
//                                     : InkResponse(
//                                         onTap: () {
//                                           cartBloc.add(GetCartEvent(
//                                               widget.fromReOrder
//                                                   ? widget.cartId
//                                                   : sharedPreferencesService
//                                                       .getString('cart_Id')
//                                                       .toString(),
//                                               widget.controller,
//                                               context));
//                                         },
//                                         child: Container(
//                                           height: 50.h,
//                                           alignment: Alignment.center,
//                                           child: Text(
//                                             "Cart is empty. Please add item to cart",
//                                             style: sans12light,
//                                           ),
//                                         ),
//                                       ),
//                                 // RelatedProductWidget(relatedProducts: ,),

//                                 SizedBox(
//                                   height: 1.h,
//                                 ),
//                               ]),
//                         ),
//                       );
//                     } else if (getstate is CartError) {
//                       return Center(
//                         child: Container(
//                             alignment: Alignment.center,
//                             height: 50.h,
//                             child: Text(
//                               "Sorry ,${getstate.error.toString()},",
//                               style: sans12light,
//                             )),
//                       );
//                     }
//                     return Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             size3,
//                             const Center(child: CircularProgressIndicator()),
//                           ],
//                         )
//                       ],
//                     );
//                   },
//                 ),
//                 BlocBuilder<CartBloc, CartState>(
//                   bloc: cartBloc,
//                   buildWhen: (previous, current) {
//                     if (current is GetCartSuccess || current is CartError) {
//                       return true;
//                     } else {
//                       return false;
//                     }
//                   },
//                   builder: (context, getstate) {
//                     if (getstate is GetCartSuccess) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           size2,
//                           Padding(
//                             padding: padding5,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   getstate.getCartModel.data?.cartDetails
//                                               ?.products?.length ==
//                                           1
//                                       ? "${getstate.getCartModel.data?.cartDetails?.products!.length ?? 0} Item"
//                                       : "${getstate.getCartModel.data?.cartDetails?.products!.length ?? 0} Items",
//                                   style: sans12bold,
//                                 ),
//                                 BlocListener<SaveCartBloc, SaveCartState>(
//                                   bloc: saveCartBloc,
//                                   listener: (context, saveState) {
//                                     if (saveState is SaveCartSuccess) {
//                                       ScaffoldMessenger.of(context)
//                                           .clearSnackBars();
//                                       ShowSnackBar.showSnackBar(
//                                         context,
//                                         "Cart Saved Successfully!",
//                                       );
//                                     } else if (saveState is SaveCartError) {
//                                       ScaffoldMessenger.of(context)
//                                           .clearSnackBars();
//                                       ShowSnackBar.showSnackBar(
//                                         context,
//                                         saveState.error,
//                                       );
//                                     }
//                                   },
//                                   child: InkWell(
//                                     onTap: () {
//                                       cartNameController.clear();

//                                       showDialog(
//                                           context: context,
//                                           builder: (BuildContext context) {
//                                             return AlertDialog(
//                                               shadowColor: Platform.isIOS
//                                                   ? AppColors.blackLight
//                                                       .withOpacity(0.5)
//                                                   : null,
//                                               titleTextStyle: sans12bold,
//                                               surfaceTintColor:
//                                                   AppColors.kwhite,
//                                               backgroundColor: AppColors.kwhite,
//                                               title: Text(
//                                                 'Enter Cart Name',
//                                                 textAlign: TextAlign.center,
//                                                 style: sans12light.copyWith(
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                               content: StatefulBuilder(builder:
//                                                   (BuildContext context,
//                                                       StateSetter setState) {
//                                                 return SizedBox(
//                                                   height: 20.h,
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       sizeMinor,
//                                                       SizedBox(
//                                                         width: 90.w,
//                                                         child: TextField(
//                                                           controller:
//                                                               cartNameController,
//                                                           onChanged: (s) {
//                                                             setState(() {});
//                                                           },
//                                                           onSubmitted:
//                                                               (value) {},
//                                                           decoration:
//                                                               InputDecoration(
//                                                             focusedBorder: OutlineInputBorder(
//                                                                 borderSide: cartNameController
//                                                                             .text
//                                                                             .length <
//                                                                         4
//                                                                     ? BorderSide(
//                                                                         color: AppColors
//                                                                             .kred)
//                                                                     : BorderSide(
//                                                                         color: AppColors
//                                                                             .kgrey77)),
//                                                             hintStyle: sans9,
//                                                             fillColor: AppColors
//                                                                 .kprofileBackgroundColor,
//                                                             contentPadding:
//                                                                 EdgeInsets.only(
//                                                                     left: 2.w,
//                                                                     top: 1.h,
//                                                                     bottom:
//                                                                         1.h),
//                                                             border:
//                                                                 const OutlineInputBorder(),
//                                                             isDense: true,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         height: 1.h,
//                                                       ),
//                                                       const Text(
//                                                         "Cart Name must be atleast 4 characters long",
//                                                       ),
//                                                       SizedBox(
//                                                         height: 2.5.h,
//                                                       ),
//                                                       BlueRectangleButton2(
//                                                         title: 'Save',
//                                                         ontap: () {
//                                                           FocusScope.of(context)
//                                                               .unfocus();

//                                                           if (cartNameController
//                                                                   .text.length <
//                                                               4) {
//                                                             ShowSnackBar
//                                                                 .showSnackBar(
//                                                               context,
//                                                               'Cart Name must be atleast 4 characters long',
//                                                             );
//                                                           } else if (cartNameController
//                                                                   .text.length >
//                                                               25) {
//                                                             ShowSnackBar
//                                                                 .showSnackBar(
//                                                               context,
//                                                               'Cart Name too long',
//                                                             );
//                                                           } else {
//                                                             saveCartBloc.add(SaveCartDataEvent(
//                                                                 getstate
//                                                                     .getCartModel
//                                                                     .data!
//                                                                     .cartDetails!
//                                                                     .idCart
//                                                                     .toString(),
//                                                                 cartNameController
//                                                                     .text));
//                                                             Navigator.pop(
//                                                                 context);
//                                                             cartNameController
//                                                                 .clear();
//                                                           }
//                                                         },
//                                                         color: AppColors.kred,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 );
//                                               }),
//                                             );
//                                           });
//                                     },
//                                     child: Text("Save your cart",
//                                         style: TextStyle(
//                                             fontFamily: 'Calibri',
//                                             fontSize: 10.sp,
//                                             fontWeight: FontWeight.w700,
//                                             color: AppColors.kblue,
//                                             decoration:
//                                                 TextDecoration.underline,
//                                             decorationColor: AppColors.kblue)),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           size1,
//                           Padding(
//                             padding: padding5,
//                             child: Material(
//                               elevation: 3,
//                               child: Container(
//                                 height: 4.h,
//                                 color: AppColors.kgreyButtonColor,
//                                 child: Row(
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 5.w),
//                                       child: Text(
//                                         "Cart Total",
//                                         style: sans12light,
//                                       ),
//                                     ),
//                                     const Spacer(),
//                                     Padding(
//                                       padding: EdgeInsets.only(right: 5.w),
//                                       child: Text(
//                                         getstate.getCartModel.data?.cartDetails
//                                                 ?.totalPrice
//                                                 .toString() ??
//                                             "AED 0.00",
//                                         style: sans12bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                           size1,
//                           BlocListener<OrderBloc, OrderState>(
//                             bloc: orderBloc,
//                             listener: (context, state) {
//                               if (state is CreateOrderLoading) {
//                               } else if (state is CreateOrderSuccess) {
//                                 sharedPreferencesService
//                                     .removeString('cart_Id');
//                                 cartBloc.add(
//                                   GetCartEvent('', widget.controller, context),
//                                 );
//                                 Navigator.pushReplacement(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => OrderSuccessScreen(
//                                       orderCreateModel: state.orderCreateModel,
//                                       controller: widget.controller,
//                                     ),
//                                   ),
//                                 ).then((value) {
//                                   cartBloc.add(GetCartEvent(
//                                       '', widget.controller, context));
//                                 });

//                                 sharedPreferencesService
//                                     .removeString('cart_Id');
//                                 // If Create Order Failed
//                               } else if (state is CreateOrderError) {
//                                 sharedPreferencesService
//                                     .removeString('cart_Id');
//                                 cartBloc.add(GetCartEvent(
//                                     '', widget.controller, context));
//                                 replaceScreen(context, const OrderFailed());
//                                 ScaffoldMessenger.of(context).clearSnackBars();
//                                 ShowSnackBar.showSnackBar(context, state.error);
//                               }
//                             },
//                             child: BlueRectangleButton(
//                                 ontap: () async {
//                                   FocusScope.of(context).unfocus();

//                                   if (getstate.getCartModel.data!.cartDetails!
//                                           .idAddressDelivery ==
//                                       0) {
//                                     ShowSnackBar.showSnackBar(context,
//                                         "Please select Delivery Address");
//                                   } else if (getstate.getCartModel.data!
//                                           .cartDetails!.idAddressInvoice ==
//                                       0) {
//                                     orderApi.updateOrderComment({
//                                       'id_cart': getstate.getCartModel.data!
//                                           .cartDetails!.idCart
//                                           .toString(),
//                                       'comment': instructionController.text
//                                     });
//                                     ShowSnackBar.showSnackBar(context,
//                                         "Please select Invoice Address");
//                                   } else if (checkBoxVal == false) {
//                                     ShowSnackBar.showSnackBar(context,
//                                         'Please agree to terms of service');
//                                   } else if (paymentValue == "...") {
//                                     ShowSnackBar.showSnackBar(context,
//                                         "Please select Payment Method");
//                                     log("payment null $paymentValue");
//                                   } else if (paymentValue == "ccavenue") {
//                                     try {
//                                       orderApi.updateOrderComment({
//                                         'id_cart': getstate.getCartModel.data!
//                                             .cartDetails!.idCart
//                                             .toString(),
//                                         'comment': instructionController.text
//                                       });
//                                       pushScreen(context,
//                                               screen: WebviewPage(
//                                                 controller: widget.controller,
//                                                 accessCode: accessCode,
//                                                 encValue: encValue,
//                                                 paymentUrl: paymentUrl,
//                                                 cartId: getstate.getCartModel
//                                                     .data!.cartDetails!.idCart
//                                                     .toString(),
//                                               ),
//                                               withNavBar: false)
//                                           .then((value) {
//                                         cartBloc.add(
//                                           GetCartEvent(
//                                               '', widget.controller, context),
//                                         );
//                                       });
//                                     } catch (e) {}
//                                   } else {
//                                     orderApi.updateOrderComment({
//                                       'id_cart': getstate.getCartModel.data!
//                                           .cartDetails!.idCart
//                                           .toString(),
//                                       'comment': instructionController.text
//                                     });
//                                     orderBloc.add(
//                                       CreateOrder({
//                                         'id_cart': getstate.getCartModel.data!
//                                             .cartDetails!.idCart
//                                             .toString(),
//                                         'payment_module': paymentValue
//                                       }, context),
//                                     );

//                                     log("payment cash $paymentValue");
//                                   }
//                                 },
//                                 title: "PLACE ORDER",
//                                 image: true,
//                                 color: AppColors.kEmailButtonBlue),
//                           ),
//                         ],
//                       );
//                     }
//                     return const SizedBox();
//                   },
//                 ),
//               ],
//             ),
//             _isLoading
//                 ? BlurryContainer(
//                     blur: 5,
//                     height: 90.h,
//                     elevation: 0,
//                     color: Colors.transparent,
//                     padding: const EdgeInsets.all(8),
//                     borderRadius: const BorderRadius.all(Radius.circular(20)),
//                     child: const Center(child: CircularProgressIndicator()),
//                   )
//                 : const SizedBox(),
//             BlocBuilder<OrderBloc, OrderState>(
//               bloc: orderBloc,
//               builder: (context, state) {
//                 if (state is CreateOrderLoading) {
//                   return BlurryContainer(
//                     blur: 5,
//                     // width: 200,
//                     height: 90.h,
//                     elevation: 0,
//                     color: Colors.transparent,
//                     padding: const EdgeInsets.all(8),
//                     borderRadius: const BorderRadius.all(Radius.circular(20)),
//                     child: const Center(child: CircularProgressIndicator()),
//                   );
//                 }
//                 return const SizedBox();
//               },
//             )
//           ],
//         )));
//   }

//   _launchUrl(String url) async {
//     if (!await launchUrl(
//       Uri.parse(url),
//       mode: LaunchMode.inAppWebView,
//       webViewConfiguration: WebViewConfiguration(
//         headers: ApiHeaders.installationHeaders,
//       ),
//     )) {
//       throw Exception('Could not launch $url');
//     }
//   }
// }
