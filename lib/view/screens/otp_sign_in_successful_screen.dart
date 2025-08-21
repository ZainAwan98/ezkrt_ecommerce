import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_service.dart';
import 'package:ezkrt/view/presistent%20Bottom%20Nav/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/internet_connection_manager.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class OTPSignInSuccessful extends StatefulWidget {
  OTPSignInSuccessful( {super.key});

  @override
  State<OTPSignInSuccessful> createState() => _OTPSignInSuccessfulState();
}

class _OTPSignInSuccessfulState extends State<OTPSignInSuccessful> {
  CartBloc cartBloc = CartBloc();
  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    // sharedPreferencesService.setBool('otpLoggedIn', false);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        NavigationService.navigatorKey.currentState!.pushReplacement(
          MaterialPageRoute(
            builder: ((context) {
              return BootomNaviBar();
            }),
          ),
        );

        cartBloc.add(
          GetCartEvent(sharedPreferencesService.getString('cart_Id'), context),
        );
        return Future.value(true);
      },
      child: Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
          child: Column(
            children: [
              size5,
              Center(
                child: Image.asset(
                  "assets/icons/ezkrt_logo.png",
                  height: 21.h,
                  width: 44.w,
                ),
              ),
              size4,
              Text(
                "Sign in Successful!",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kred),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                "Ready to explore a new world of online\nshopping?",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontSize: 11.sp,
                    color: AppColors.kgrey77),
                textAlign: TextAlign.center,
              ),
              Image.asset(
                "assets/icons/16.png",
                height: 34.h,
                width: 81.w,
              ),
              SizedBox(
                height: 1.h,
              ),
              RegistrationPhaseButton(
                ontap: () {
                  setState(() {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConnectivityManager(
                            child: BootomNaviBar(
                              cameFromSplash: true,
                            ),
                          ),
                        ),
                        (route) => false);

                    cartBloc.add(
                      GetCartEvent(
                          sharedPreferencesService.getString('cart_Id'),
                          context),
                    );
                  });
                },
                title: "Shop Now",
                color: AppColors.kred,
              ),
            ],
          ),
        )),
      ),
    );
  }
}
