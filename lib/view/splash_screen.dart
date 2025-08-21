/*
 * File: splash_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'dart:async';
// Your Dart code goes here
import 'dart:developer';
import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/cart_api.dart';
import 'package:ezkrt/Utils/internet_connection_manager.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/navigation_service.dart';
import 'package:ezkrt/deeplinks_route.dart';
import 'package:ezkrt/view/Widgets/expireSessionWidget.dart';
import 'package:ezkrt/view/screens/no_internet_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sizer/sizer.dart';

import '../Api Services/Api Base/installation_api.dart';
import '../Api Services/Api Header/api_header.dart';
import '../Api Services/api_urls.dart';
import '../Utils/app_logs.dart';
import 'presistent Bottom Nav/nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  CartApi cartApi = CartApi();

  String? appID;

  /* -------------------------------------------------------------------------- */
  /*                           VALIDATE TOKEN FUNTION                           */
  /* -------------------------------------------------------------------------- */

  Future<String> validateToken() async {
    String isTokenValid = 'false';
    try {
      var request = http.Request(
        'GET',
        Uri.parse(baseUrl + validateTokenEndpoint),
      );
      request.headers.addAll(ApiHeaders().profileHeaders);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        isTokenValid = 'true';
      } else if (response.statusCode == 401) {
        isTokenValid = 'false';
      } else {
        isTokenValid = 'false';
      }
    } on SocketException {
      isTokenValid = 'SocketException';
      replaceScreen(
        context,
        ConnectivityManager(
          cameFromSplashNoInternet: true,
          child: const NoInternetScreen(),
        ),
      );
    }
    return isTokenValid;
  }

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  /* -------------------------------------------------------------------------- */
  /*                       DEEP LINKS INITIALIZE FUNCTION                       */
  /* -------------------------------------------------------------------------- */

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();
    // Handle links
    _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
      try {
        AppLogs.debugPrint('deep link received');

        DeeplinksRoute().decideRoute(
          NavigationService.navigatorKey.currentContext!,
          uri.toString(),
        );
        AppLogs.debugPrint('onAppLinkkk: $uri');
      } catch (e) {
        AppLogs.debugPrint('Error is : $e');
      }
      // openAppLink(uri);
    });
  }

  _readAndroidBuildData(AndroidDeviceInfo build) {
    return build;
  }

  _readIOSBuildData(IosDeviceInfo build) {
    return build;
  }

/* -------------------------------------------------------------------------- */
/*                             GET APP ID FUNCTION                            */
/* -------------------------------------------------------------------------- */

  getAppId() async {
    bool gotFirebaseToken = false;
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    // FirebaseFirestore firebase = FirebaseFirestore.instance;
    AndroidDeviceInfo deviceData;
    deviceData = _readAndroidBuildData(await deviceInfoPlugin.androidInfo);
    await messaging.getToken().then((value) {
      gotFirebaseToken = true;

      sharedPreferencesService.setString('device_Id', value.toString());
      setState(() {
        appID = sharedPreferencesService.getString("installationId");
      });
      if (appID!.isEmpty) {
        BaseInstallationApi().installApi(
          "ae.oma.ezkrt",
          "2.0",
          Platform.isAndroid ? "android" : "IOS",
          Platform.localeName,
          DateTime.now().timeZoneOffset.inHours.toString(),
          deviceData.version.release,
          deviceData.brand,
          value.toString(),
        );
      } else {
        log(appID.toString());
      }
    });
    return gotFirebaseToken;
  }

  Future getAppIdIOS() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    var setting = messaging.getNotificationSettings();
    bool gotFirebaseToken = false;
    setting.then((value) => {log("<><>$value")});
    IosDeviceInfo devicedata =
        _readIOSBuildData(await deviceInfoPlugin.iosInfo);
    await messaging.getToken().then((value) {
      gotFirebaseToken = true;
      sharedPreferencesService.setString('device_Id', value.toString());
      setState(() {
        appID = sharedPreferencesService.getString("installationId");
      });
      if (appID!.isEmpty || appID == null) {
        BaseInstallationApi().installApi(
          "ae.oma.ezkrt",
          "1.0.1",
          Platform.isAndroid ? "android" : "IOS",
          Platform.localeName,
          DateTime.now().timeZoneOffset.inHours.toString(),
          devicedata.systemVersion,
          devicedata.systemName,
          sharedPreferencesService.getString('device_Id'),
        );
      }
    });
    return gotFirebaseToken;
  }

/* -------------------------------------------------------------------------- */
/*                  EXTRACT INFORMATION FROM PRODUCT FUNCTION                 */
/* -------------------------------------------------------------------------- */

  @override
  void initState() {
    sharedPreferencesService.setString('updateApp', 'false');
    print(
        "App Id ${sharedPreferencesService.getString('device_Id').toString()}");

    initDeepLinks();
    if (Platform.isAndroid) {
      // DeepLinkHandler.initialize(context);
      _handleNavigationForAndroid();
    } else {
      _handleNavigation();
    }

    // Instantiate NewVersion manager object (Using GCP Console app as example)

    // const simpleBehavior = true;

    super.initState();
  }

  _handleNavigation() async {
    bool gotToken = await getAppIdIOS();
    if (gotToken) {
      if (sharedPreferencesService.getString("loginToken").isNotEmpty) {
        validateToken().then((value) {
          if (value == 'true') {
            Future.delayed(const Duration(seconds: 3), () {
              replaceScreen(
                context,
                ConnectivityManager(
                  child: BootomNaviBar(
                    cameFromSplash: true,
                  ),
                ),
              );
            });
          } else if (value == 'false') {
            ExpireSessionWidget().expireSession();
          } else if (value == 'SocketException') {}
        });
      } else {
        _checkConnectivity();
      }
    } else {
      _checkConnectivity();
    }
  }

  _handleNavigationForAndroid() async {
    bool gotToken = await getAppId();
    if (gotToken) {
      if (sharedPreferencesService.getString("loginToken").isNotEmpty) {
        validateToken().then((value) {
          if (value == 'true') {
            Future.delayed(const Duration(seconds: 3), () {
              replaceScreen(
                context,
                ConnectivityManager(
                  child: BootomNaviBar(
                    cameFromSplash: true,
                  ),
                ),
              );
            });
          } else if (value == 'false') {
            ExpireSessionWidget().expireSession();
          } else if (value == 'SocketException') {}
        });
      } else {
        _checkConnectivity();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: 50.h,
          width: 60.w,
          child: Image.asset(
            "assets/iconsuo/ezkrt_logo.gif",
          ),
        ),
      ),
    );
  }

  _checkConnectivity() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult[0] == ConnectivityResult.none) {
      replaceScreen(
        BuildContext,
        ConnectivityManager(
          cameFromSplashNoInternet: true,
          child: const NoInternetScreen(),
        ),
      );
    } else if (connectivityResult[0] == ConnectivityResult.mobile ||
        connectivityResult[0] == ConnectivityResult.wifi) {
      Future.delayed(const Duration(seconds: 3), () {
        replaceScreen(context, ConnectivityManager(child: BootomNaviBar()));
      });
    }
  }
}
