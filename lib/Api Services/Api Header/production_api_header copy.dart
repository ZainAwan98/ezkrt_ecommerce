// import 'dart:convert';

// import 'package:ezkrt/Api%20Services/api_urls.dart';
// import 'package:ezkrt/Utils/getter_setter.dart';
// import 'package:ezkrt/Utils/navigation_service.dart';
// import 'package:ezkrt/view/Widgets/expireSessionWidget.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// String basicAuth =
//     "Basic ${base64Encode(utf8.encode('ezkrtadmin:I!2k2Qz2o9'))}";

// String productionAuth = "Authorization";
// // String installationId = box.read('installationId');
// final sharedPreferencesService = SharedPreferencesService();

// String installationId = sharedPreferencesService.getString('installationId');
// String loginToken = sharedPreferencesService.getString('loginToken');

// class ApiHeaders {
//   bool isDialogShowing = false;
//   String username = 'ezkrtadmin';
//   String password = 'I!2k2Qz2o9';

// /* -------------------------------------------------------------------------- */
// /*               Header  , Almost used in all request in Staging              */
// /* -------------------------------------------------------------------------- */

//   static Map<String, String> installationHeaders = {
//     'content-type': 'application/json',
//     'Authorization':
//         baseUrl == "https://stage.ezkrt.com/webservices/request.php?method="
//             ? basicAuth
//             : productionAuth,
//   };

//   static Map<String, String> registrationHeaders = {
//     'authorization':
//         baseUrl == "https://stage.ezkrt.com/webservices/request.php?method="
//             ? basicAuth
//             : productionAuth,
//     'Installation-Id': sharedPreferencesService.getString('installationId'),
//   };
//   static Map<String, String> apiHeaders = {
//     'Authorization':
//         baseUrl == "https://stage.ezkrt.com/webservices/request.php?method="
//             ? basicAuth
//             : productionAuth,
//     'Installation-Id': sharedPreferencesService.getString('installationId')
//   };
//   Map<String, String> profileHeaders = {
//     'Content-Type': 'application/json',
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     // 'Authorization': productionAuth,
//     'Installation-Id': sharedPreferencesService.getString('installationId')
//   };
//   Map<String, String> wishlistHeader = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     // 'Authorization': productionAuth,
//     'Installation-Id': sharedPreferencesService.getString('installationId'),
//   };
//   Map<String, String> addToCartHeaders = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     'Installation-Id': sharedPreferencesService.getString('installationId'),
//     'Content-Type': 'application/json',
//     // 'Authorization': productionAuth,
//   };
//   Map<String, String> addAdressHeader = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     // 'Authorization': productionAuth,
//     'Installation-Id': sharedPreferencesService.getString('installationId')
//   };

//   Map<String, String> accountHeaders = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     'Content-Type': 'application/json',
//     'Installation-Id': installationId,
//     // 'Authorization': productionAuth,
//     // 'Cookie':
//     //     'PHPSESSID=731i4s8l164c46g9he7kc3nb4o; PrestaShop-f948dba54ee71cc342d9c85c46a25cca=def50200931efd7d4fbcba72bf0ae22dd5ec3225fdf3a6956c1bdb1b6a9177c8fd26b812622f8498d3a0cee94cbb24cd702546f3088240f5a3bdb457af9989bb553962d9322e1b32719109db5d50fedc1875a3e6b2c88474ce298b18dea24f1f816d63a8687345396bdf4257c71804722dbc6fe8373b67810925724a3febd03f78d3c3d365e308a44ee9e3aa28187ec82bd0b34d9693321856c89c44881ff34d23aed6c29ed8e87579b00fea2c906b96d2e6dab76cf302938fe544c28158906d74661fee1f07999b0105216106ddedec900794fdd633a083997dbb2c006ba1d52cc6d55daec4a09933a5991c420a7142153a658b3ab4ecd97f49d49fa774ba8515cf4b17bd0405ce98774930d1afd70bc3d2d573b61705229a5613d246ff21b06ed5c376b279d9f3dc91a0d3bd1bea52efcb3f88bbb67e7132fff0c155ecfb9db7861351d83c403320a0d141c53a2ef46666aa40ef0fc1cb25fd0802328415d112cc635a7eda0e889b13ade594db8b947e9e7b6f79de65ab9237121140a0e25b765b69d2b62aaca0c3f62613585e5e4efdbc004461621541c1aa3e0fbda63ad3ab0fe6e72b86712f297890ee61f07d9620285e2955506f21bad7cee8310938149e5b0dfbea96ae6a2374aa5be83e0c1bcdf9d7b50a16b1745bfc2b1c0b9752e5255923f9c0fe2fe43c8e1c3efaf551a9343e1fb7be7fd8a0dbb5529686c7add2c5c0bc62638af20effb64b9c3ad795b1b2f7406bc596a594969d0c09f82bf7055b854628786f41379b5d771ae22687363c16b31d78f0560b9f13ef40298c4e8cb7c22db1a778818be66a92fc98fb'
//   };

//   var deleteAccountHeaders = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     'Content-Type': 'application/json',
//     'Installation-Id': installationId,
//     // 'Authorization': productionAuth,
//     // 'Cookie':
//     //     'PHPSESSID=731i4s8l164c46g9he7kc3nb4o; PrestaShop-f948dba54ee71cc342d9c85c46a25cca=def50200931efd7d4fbcba72bf0ae22dd5ec3225fdf3a6956c1bdb1b6a9177c8fd26b812622f8498d3a0cee94cbb24cd702546f3088240f5a3bdb457af9989bb553962d9322e1b32719109db5d50fedc1875a3e6b2c88474ce298b18dea24f1f816d63a8687345396bdf4257c71804722dbc6fe8373b67810925724a3febd03f78d3c3d365e308a44ee9e3aa28187ec82bd0b34d9693321856c89c44881ff34d23aed6c29ed8e87579b00fea2c906b96d2e6dab76cf302938fe544c28158906d74661fee1f07999b0105216106ddedec900794fdd633a083997dbb2c006ba1d52cc6d55daec4a09933a5991c420a7142153a658b3ab4ecd97f49d49fa774ba8515cf4b17bd0405ce98774930d1afd70bc3d2d573b61705229a5613d246ff21b06ed5c376b279d9f3dc91a0d3bd1bea52efcb3f88bbb67e7132fff0c155ecfb9db7861351d83c403320a0d141c53a2ef46666aa40ef0fc1cb25fd0802328415d112cc635a7eda0e889b13ade594db8b947e9e7b6f79de65ab9237121140a0e25b765b69d2b62aaca0c3f62613585e5e4efdbc004461621541c1aa3e0fbda63ad3ab0fe6e72b86712f297890ee61f07d9620285e2955506f21bad7cee8310938149e5b0dfbea96ae6a2374aa5be83e0c1bcdf9d7b50a16b1745bfc2b1c0b9752e5255923f9c0fe2fe43c8e1c3efaf551a9343e1fb7be7fd8a0dbb5529686c7add2c5c0bc62638af20effb64b9c3ad795b1b2f7406bc596a594969d0c09f82bf7055b854628786f41379b5d771ae22687363c16b31d78f0560b9f13ef40298c4e8cb7c22db1a778818be66a92fc98fb'
//   };

//   Map<String, String> getCartApiHeaders = {
//     'Content-Type': 'application/json',
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     // 'Authorization': productionAuth,
//     'Installation-Id': installationId
//   };

//   Map<String, String> returnTheOrderHeaders = {
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     'Content-Type': 'application/json',
//     'Installation-Id': installationId,
//     // 'Authorization': productionAuth,
//   };
//   Map<String, String> getSearchDataHeaders = {
//     'Accept': 'application/json',
//     'authorization':
//         "Basic ${base64Encode(utf8.encode('ezkrtadmin:I!2k2Qz2o9'))}",
//     'Installation-Id': installationId
//   };
//   Map<String, String> getCustomerDetailHeaders = {
//     'Content-Type': 'application/json',
//     'Authorization':
//         "Bearer ${sharedPreferencesService.getString('loginToken')}",
//     'Staging-Authorization': basicAuth,
//     'Installation-Id': installationId
//   };

//   returnloginResponseJson(http.Response response) {
//     switch (response.statusCode) {
//       case 200:
//         var responseJson = jsonDecode(response.body);
//         return responseJson;
//       case 400:
//         var responseError = jsonDecode(response.body.toString());
//         return responseError;
//       case 401:
//         var responseError = jsonDecode(response.body.toString());

//         sharedPreferencesService.removeString('loginToken');
//         BuildContext appContext =
//             NavigationService.navigatorKey.currentContext!;
//         // Restart.restartApp(webOrigin: '[your main route]');

//         if (!isDialogShowing) {
//           isDialogShowing = true;
//           ExpireSessionWidget().expireSession();
//         }
//         return null;
//       case 500:
//         var responseError = jsonDecode(response.body.toString());
//         return responseError;
//       case 422:
//         var responseError = jsonDecode(response.body);
//         return responseError;

//       default:
//         return Exception("Error ${response.statusCode.toString()}");
//     }
//   }
// }
