/*
 * File: main.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:ezkrt/Bloc/Categories%20Bloc/categories_bloc.dart';
import 'package:ezkrt/Bloc/Coupon%20Bloc/coupon_bloc.dart';
import 'package:ezkrt/Bloc/Home%20Screen%20Bloc/home_screen_bloc_bloc.dart';
import 'package:ezkrt/Bloc/Login%20Bloc/login_bloc.dart';
import 'package:ezkrt/Bloc/Order%20Bloc/order_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Detail%20Bloc/product_detail_bloc.dart';
import 'package:ezkrt/Bloc/Registration%20Bloc/registration_bloc.dart';
import 'package:ezkrt/Bloc/Saved%20Cart%20Bloc/save_cart_bloc.dart';
import 'package:ezkrt/Bloc/Verify%20OTP%20Bloc/verify_otp_bloc.dart';
import 'package:ezkrt/Bloc/send%20OTP%20Bloc/send_otp_bloc.dart';
import 'package:ezkrt/Utils/fcm_handler.dart';
import 'package:ezkrt/Utils/getter_setter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:sizer/sizer.dart';

import 'Bloc/Addresses Bloc/addresses_bloc.dart';
import 'Bloc/Best Seller Bloc/best_seller_bloc.dart';
import 'Bloc/Cart Bloc/cart_bloc.dart';
import 'Bloc/CustomerProfile Bloc/customer_profile_bloc.dart';
import 'Bloc/Forgot Password/forgot_password_bloc.dart';
import 'Bloc/Product Smart Search/product_smart_search_bloc.dart';
import 'Bloc/Wishlist Bloc/wishlish_bloc.dart';
import 'Utils/app_colors.dart';
import 'Utils/navigation_service.dart';
import 'view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  MobileAds.instance.initialize();

  NotificationHandler notificationHandler = NotificationHandler();
  await notificationHandler.initNotifications();

  final sharedPreferencesService = SharedPreferencesService();
  await sharedPreferencesService.initialize();

  await FlutterDownloader.initialize(debug: false, ignoreSsl: false);

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return MultiBlocProvider(
        providers: [
          BlocProvider<HomeScreenBloc>(create: (context) => HomeScreenBloc()),
          BlocProvider<BestSellerBloc>(create: (context) => BestSellerBloc()),
          BlocProvider<RegistrationBloc>(
              create: (context) => RegistrationBloc()),
          BlocProvider<LoginBloc>(create: (context) => LoginBloc()),
          BlocProvider<VerifyOtpBloc>(create: (context) => VerifyOtpBloc()),
          BlocProvider<SendOtpBloc>(create: (context) => SendOtpBloc()),
          BlocProvider<ForgotPasswordBloc>(
              create: (context) => ForgotPasswordBloc()),
          BlocProvider<ProductSmartSearchBloc>(
              create: (context) => ProductSmartSearchBloc()),
          BlocProvider<CategoriesBloc>(create: (context) => CategoriesBloc()),
          BlocProvider<ProductDetailBloc>(
              create: (context) => ProductDetailBloc()),
          BlocProvider<CustomerProfileBloc>(
              create: (context) => CustomerProfileBloc()),
          BlocProvider<AddressesBloc>(create: (context) => AddressesBloc()),
          BlocProvider<WishlishtBloc>(create: (context) => WishlishtBloc()),
          BlocProvider<CartBloc>(
            create: (context) => CartBloc(),
            lazy: false,
          ),
          BlocProvider<CouponBloc>(create: (context) => CouponBloc()),
          BlocProvider<OrderBloc>(create: (context) => OrderBloc()),
          BlocProvider<SaveCartBloc>(create: (context) => SaveCartBloc()),
        ],
        child: MaterialApp(
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1)),
              child: child!,
            );
          },
          title: 'eZkrt',
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigationService.navigatorKey,
          theme: ThemeData(
            textTheme: TextTheme(
              bodySmall: TextStyle(color: AppColors.kgrey),
              bodyLarge: TextStyle(color: AppColors.kgrey),
              bodyMedium: TextStyle(color: AppColors.kgrey),
              displaySmall: TextStyle(color: AppColors.kgrey),
              displayMedium: TextStyle(color: AppColors.kgrey),
              displayLarge: TextStyle(color: AppColors.kgrey),
            ),
            // useMaterial3: true,
            scaffoldBackgroundColor: AppColors.kwhite,
            fontFamily: "OpenSans",
            primarySwatch: Colors.blue,
          ),
          home: const SplashScreen(),
          // home: OTPScreen(
          //     controller: PersistentTabController(),
          //     phoneNumber: "xxx",
          //     type: "type"),
        ),
      );
    });
  }
}
