/*
 * File: deeplinks_route.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:20/11/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:ezkrt/Utils/internet_connection_manager.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/view/presistent%20Bottom%20Nav/nav_bar.dart';
import 'package:ezkrt/view/screens/dynamic_product_list_screen.dart';
import 'package:ezkrt/view/screens/order_history_list.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:ezkrt/view/screens/wishlist_screen.dart';
import 'package:ezkrt/view/welcome_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Utils/controller_singelton.dart';
import 'view/screens/cart_checkout.dart';
import 'view/screens/profile_menu_screen.dart';
import 'view/screens/vouchers_screen.dart';

class DeeplinksRoute {
  var token = sharedPreferencesService.getString('loginToken');

  final tabController = persistentTabControllerSingleton.controller;
  decideRoute(context, String link) {
    Uri uri = Uri.parse(link);
    List<String> pathSegments = uri.path.split('/');
    if (pathSegments[1] != 'content' &&
        pathSegments.length > 2 &&
        isNumeric(pathSegments[2].split('-').first)) {
      if (pathSegments.length > 3 &&
          isNumeric(pathSegments[3].split('-').first)) {
        AppLogs.applog("", pathSegments[2].split('-').first);
        AppLogs.debugPrint(pathSegments[2].split('-').first);
        AppLogs.debugPrint(pathSegments[2].split('-').first);
        pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
            child: BootomNaviBar(
              child: ProductDetailScreen(
                productID: pathSegments[2].split('-').first,
                body: {
                  'id_product': pathSegments[2].split('-').first,
                  'id_customization': '0',
                  'id_product_attribute': pathSegments[3].split('-').first,
                },
              ),
            ),
          ),
        );
      } else {
        pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
            child: BootomNaviBar(
              child: ProductDetailScreen(
                productID: pathSegments[2].split('-').first,
                body: {
                  'id_product': pathSegments[2].split('-').first,
                  'id_customization': "0",
                },
              ),
            ),
          ),
        );
      }
    } else if (pathSegments.length > 1 &&
        isNumeric(pathSegments[1].split('-').first)) {
      pushAndRemoveUntilScreen(
        context,
        ConnectivityManager(
          cameFromSplashNoInternet: false,
          child: BootomNaviBar(
            child: DynamicProductListScreen(
              idcategory: pathSegments[1].split('-').first,
              page: 1,
              fromHome: false,
              method: 'product-list',
              isDeepLink: true,
            ),
          ),
        ),
      );
      // nextScreen(
      //   context,
      //   DynamicProductListScreen(
      //     idcategory: pathSegments[1].split('-').first,
      //     controller: tabController,
      //     page: 1,
      //     fromHome: false,
      //     method: 'product-list',
      //   ),
      // );
    }
    if (pathSegments.length > 1 && pathSegments[1] == 'brand') {
      if (pathSegments.length > 2) {
        /* -------------------------------------------------------------------------- */
        /*                                New Code here                               */
        /* -------------------------------------------------------------------------- */
        pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
            child: BootomNaviBar(
                child: DynamicProductListScreen(
                    method:
                        'product-list&id_manufacturer=${pathSegments[2].split('-').first}',
                    idcategory: '',
                    fromHome: true,
                    page: 1)
                // SellerScreen(tabController, pathSegments[2].split('-').first),
                ),
          ),
        );

        /* -------------------------------------------------------------------------- */
        /*                                New Code here                               */
        /* -------------------------------------------------------------------------- */
        // pushAndRemoveUntilScreen(
        //   context,
        //   ConnectivityManager(
        //     child: BootomNaviBar(
        //       child:
        //           SellerScreen(tabController, pathSegments[2].split('-').first),
        //     ),
        //   ),
        // );
      }
    } else if (pathSegments.length > 1 && pathSegments[1] == 'content') {
      launchUrlFAQ(
          "https://ezkrt.com/content/${pathSegments[2]}-frequently-asked-questions?content_only=1");
    } else if (pathSegments.length > 1 && pathSegments[1] == 'cart') {
      pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
              child: BootomNaviBar(
            child: CartCheckOutScreen(
              cartId: '',
              controller: tabController,
            ),
          )));
    } else if (pathSegments.length > 1 && pathSegments[1] == 'my-wishlist') {
      if (token.isEmpty || token == "") {
        pushAndRemoveUntilScreen(
            context,
            ConnectivityManager(
                child: BootomNaviBar(
              child: const LoginHomeScreen(),
            )));
      } else {
        pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
            child: BootomNaviBar(
              child: WishListScreen(
                isBackButton: false,
              ),
            ),
          ),
        );
      }
    } else if (pathSegments.length > 1 && pathSegments[1] == 'order-history') {
      var token = sharedPreferencesService.getString('loginToken');
      if (token.isEmpty || token == "") {
        pushAndRemoveUntilScreen(
            context,
            ConnectivityManager(
                child: BootomNaviBar(
              child: const LoginHomeScreen(),
            )));
      } else {
        pushAndRemoveUntilScreen(
            context,
            ConnectivityManager(
                child: BootomNaviBar(
                    child: OrderHistoryScreen(
              is_back: false,
            ))));
      }
    } else if (pathSegments.length > 1 && pathSegments[1] == 'discount') {
      pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
              child: BootomNaviBar(
            child: VouchersScreen(
              backButton: false,
            ),
          )));
    } else if (pathSegments.length > 1 && pathSegments[1] == 'my-account') {
      pushAndRemoveUntilScreen(
          context,
          ConnectivityManager(
              child: BootomNaviBar(
            child: const ProfileMenuScreen(),
          )));
    }
  }

  launchUrlFAQ(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppBrowserView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  bool isNumeric(String str) {
    if (str.isEmpty) {
      return false;
    }
    final numericRegex = RegExp(r'^-?[0-9]+$');
    return numericRegex.hasMatch(str);
  }
}
