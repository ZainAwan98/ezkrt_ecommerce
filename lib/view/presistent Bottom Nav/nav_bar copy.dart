// /*
//  * File: nav_bar.dart
//  * ------------------------
//  * Created By: Mubashir Nawaz
//  * Last Modified By: Mubashir Nawaz
//  * Last Modified Date:30/09/2024.
//  */

// import 'package:badges/badges.dart' as badges;
// import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
// import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
// import 'package:ezkrt/Utils/app_colors.dart';
// import 'package:ezkrt/Utils/controller_singelton.dart';
// import 'package:ezkrt/Utils/navigation_service.dart';
// import 'package:ezkrt/deeplinks_route.dart';
// import 'package:ezkrt/view/screens/profile_menu_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:new_version_plus/new_version_plus.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import 'package:sizer/sizer.dart';

// import '../../Api Services/Api Header/cart_manager.dart';
// import '../../Utils/text_styles.dart';
// import '../Widgets/Home Screen Widgets/new_version_dialoge_widget.dart';
// import '../screens/cart_checkout.dart';
// import '../screens/categories_main_screen.dart';
// import '../screens/dynamic_product_list_screen.dart';
// import '../screens/home_screen.dart';

// class BootomNaviBar extends StatefulWidget {
//   bool? cameFromSplash;
//   bool? isDeepLink;
//   bool? fromHome;
//   Uri? uri;
//   Widget? child;
//   bool isDeepLinkTabActivated = false;
//   BootomNaviBar({
//     super.key,
//     this.cameFromSplash = false,
//     fromHome = false,
//     this.isDeepLink,
//     this.uri,
//     this.child,
//   });

//   @override
//   State<BootomNaviBar> createState() => _BootomNaviBarState();
// }

// // final GlobalKey<EasyDropdownState> dropDownKey = GlobalKey();

// class _BootomNaviBarState extends State<BootomNaviBar> {
//   CartBloc cartBloc = CartBloc();
//   CartManager cartManager = CartManager();
//   int cartItemsCount = 0;
//   PersistentTabController? _controller;

//   @override
//   void initState() {
//     _controller = persistentTabControllerSingleton.controller;

//     // }
//     if (widget.isDeepLink != null && widget.isDeepLink!) {
//       DeeplinksRoute().decideRoute(
//         NavigationService.navigatorKey.currentContext,
//         widget.uri.toString(),
//       );
//       setState(() {
//         widget.cameFromSplash = true;
//       });
//     } else {
//       cartBloc = context.read<CartBloc>();

//       _controller = PersistentTabController(initialIndex: 0);

//       cartBloc.add(
//           GetCartEvent(sharedPreferencesService.getString("cart_Id"), context));
//       setState(() {
//         widget.cameFromSplash = false;
//       });
//     }
//     _controller!.addListener(() {});
//     var dialogVisible = sharedPreferencesService.getString(
//       'updateApp',
//     );
//     if (dialogVisible == 'false') {
//       final newVersion = NewVersionPlus(
//         iOSId: '6477569040',
//         androidId: 'com.ezkrt.ae.b2c',
//         androidPlayStoreCountry: "es_ES",
//         androidHtmlReleaseNotes: true, //support country code
//       );
//       NewVersionUpdateWidget().advancedStatusCheck(newVersion, context);
//       sharedPreferencesService.setString('updateApp', 'true');
//     }
//     super.initState();
//   }

//   List<PersistentTabConfig> _tabs() => [
//         PersistentTabConfig(
//           screen: widget.child != null ? widget.child! : const HomeScreen(),
//           item: ItemConfig(
//             icon: SvgPicture.asset(
//               "assets/icons/btb_home.svg",
//               height: 5.h,
//               color: _controller!.index == 0 ? AppColors.kred : AppColors.kgrey,
//             ),
//             title: "Home",
//             // activeColorSecondary: AppColors.kred,
//             activeForegroundColor: AppColors.kred,
//             inactiveBackgroundColor: AppColors.kgrey,
//           ),
//         ),
//         PersistentTabConfig(
//           screen: const CategoriesMainScreen(),
//           item: ItemConfig(
//             icon: SvgPicture.asset(
//               "assets/icons/btb_categories.svg",
//               color: _controller!.index == 1 ? AppColors.kred : AppColors.kgrey,
//             ),
//             title: "Categories",
//             activeForegroundColor: AppColors.kred,
//             inactiveBackgroundColor: AppColors.kgrey,
//           ),
//         ),
//         PersistentTabConfig(
//           screen: DynamicProductListScreen(
//               method: "product-list", idcategory: "", fromHome: false, page: 1),
//           item: ItemConfig(
//             icon: SvgPicture.asset(
//               "assets/icons/btb_deals.svg",
//               height: 5.h,
//               color: _controller!.index == 2 ? AppColors.kred : AppColors.kgrey,
//             ),
//             title: "Deals",
//             activeForegroundColor: AppColors.kred,
//             inactiveBackgroundColor: AppColors.kgrey,
//           ),
//         ),
//         PersistentTabConfig(
//           screen: CartCheckOutScreen(
//             cartId: sharedPreferencesService.getString('cart_Id'),
//             controller: _controller!,
//           ),
//           item: ItemConfig(
//             icon: BlocConsumer(
//               bloc: cartBloc,
//               listener: (context, state) {
//                 if (state is GetCartSuccess) {
//                   setState(() {
//                     if (state.getCartModel.data!.cartDetails != null) {
//                       cartItemsCount = state
//                           .getCartModel.data!.cartDetails!.products!.length;
//                     } else {
//                       cartItemsCount = 0;
//                     }
//                   });
//                 } else if (state is AddToCartSuccess) {
//                   setState(() {
//                     cartItemsCount = state.addToCartModel.data == null
//                         ? state
//                             .addToCartModel.data!.cartDetails!.products!.length
//                         : 0;
//                   });
//                 } else if (state is UpdateCartSuccess) {
//                   setState(() {
//                     cartItemsCount = state.updateCartModel.data == null
//                         ? state
//                             .updateCartModel.data!.cartDetails!.products!.length
//                         : 0;
//                   });
//                 } else if (state is CartError) {
//                   if (state.error == "No cart found" ||
//                       state.error == "No product found in cart" ||
//                       state.error == "id_cart field is required") {
//                     setState(() {
//                       cartItemsCount = 0;
//                     });
//                   }
//                 }
//               },
//               builder: (context, state) {
//                 return cartItemsCount == 0
//                     ? SvgPicture.asset(
//                         "assets/icons/btb_cart.svg",
//                         height: 5.h,
//                         color: _controller!.index == 3
//                             ? AppColors.kred
//                             : AppColors.kgrey,
//                       )
//                     : badges.Badge(
//                         badgeContent: Text(
//                           // cartManager.cartCount.toString(),
//                           cartItemsCount.toString(),
//                           style: sans12light.copyWith(color: AppColors.kwhite),
//                         ),
//                         child: SvgPicture.asset(
//                           "assets/icons/btb_cart.svg",
//                           height: 5.h,
//                           color: _controller!.index == 3
//                               ? AppColors.kred
//                               : AppColors.kgrey,
//                         ),
//                       );
//               },
//             ),
//             title: "Cart",
//             activeForegroundColor: AppColors.kred,
//             inactiveBackgroundColor: AppColors.kgrey,
//           ),
//         ),
//         PersistentTabConfig(
//           screen: const ProfileMenuScreen(),
//           item: ItemConfig(
//             icon: SvgPicture.asset(
//               "assets/icons/btb_profile.svg",
//               height: 5.h,
//               color: _controller!.index == 4 ? AppColors.kred : AppColors.kgrey,
//             ),
//             title: "Profile",
//             activeForegroundColor: AppColors.kred,
//             inactiveBackgroundColor: AppColors.kgrey,
//           ),
//         ),
//       ];

//   @override
//   Widget build(BuildContext context) {
//     return
//         //  Scaffold(
//         //     body:
//         PopScope(
//       canPop: true,
//       child: PersistentTabView(
//         tabs: _tabs(),
//         navBarBuilder: (navBarConfig) => Style1BottomNavBar(
//           navBarConfig: navBarConfig,
//         ),
//         onTabChanged: (value) {
//           if (value != 0) {
//             widget.child = null;
//           }

//           setState(() {});
//         },
//         popActionScreens: PopActionScreensType.all,
//         controller: _controller,
//         resizeToAvoidBottomInset: true,
//         stateManagement: false,
//         popAllScreensOnTapOfSelectedTab: true,
//         popAllScreensOnTapAnyTabs: false,
//         navBarOverlap: const NavBarOverlap.full(),
//       ),
//     );

//     // );
//   }
// }
