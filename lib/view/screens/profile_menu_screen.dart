/*
 * File: profile_menu_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/gdpr_screen.dart';
import 'package:ezkrt/view/screens/profile_screen.dart';
import 'package:ezkrt/view/screens/saved_cart_list_screen.dart';
import 'package:ezkrt/view/screens/wishlist_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/api_urls.dart';
import '../../Package Files/blurry_container.dart';
import '../../Utils/app_images.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/controller_singelton.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../welcome_screen.dart';
import 'account_screen_setting.dart';
import 'all_addressess.dart';
import 'all_return_requests.dart';
import 'coming_soon_screen.dart';
import 'faqs_screen.dart';
import 'my_requests_screen.dart';
import 'notifications_screen.dart';
import 'order_history_list.dart';
import 'select_delivery_location_screen.dart';
import 'vouchers_screen.dart';

class ProfileMenuScreen extends StatefulWidget {
  const ProfileMenuScreen({super.key});

  @override
  State<ProfileMenuScreen> createState() => _ProfileMenuScreenState();
}

class _ProfileMenuScreenState extends State<ProfileMenuScreen> {
  final tabController = persistentTabControllerSingleton.controller;

  CartBloc cartBloc = CartBloc();
  final bool _isLoading = false;

  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    cartBloc.add(GetCartEvent('', context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                size1,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 15.sp,
                      ),
                      sharedPreferencesService
                              .getString('emirateName')
                              .isNotEmpty
                          ? SizedBox(
                              width: 40.w,
                              child: Text.rich(TextSpan(
                                  text: 'Delivering to ',
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                  ),
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text:
                                          "${sharedPreferencesService.getString("emirateName")} ",
                                      style: TextStyle(
                                          fontSize: 10.sp,
                                          color: AppColors.kblue),
                                    )
                                  ])),
                            )
                          : Text('Select Delivery Location',
                              style: sans12light.copyWith(
                                  color: AppColors.kgrey77)),
                      const Spacer(),
                      TextButton(
                          onPressed: () {
                            pushScreen(context,
                                    withNavBar: false,
                                    screen:
                                        const SelectDeliveryLocationScreen())
                                .then((_) {
                              setState(() {});
                            });
                          },
                          child: sharedPreferencesService
                                  .getString('emirateName')
                                  .isNotEmpty
                              ? Text(
                                  AppStrings().changeAddress,
                                  style: sans12light.copyWith(
                                    color: AppColors.kgrey77,
                                  ),
                                )
                              : Text(
                                  'Select',
                                  style: sans12light.copyWith(
                                      color: AppColors.blueAccent),
                                )),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              sharedPreferencesService
                                      .getString("loginToken")
                                      .isNotEmpty
                                  ? nextScreen(context, OrderHistoryScreen())
                                  : pushScreen(context,
                                          screen: const LoginHomeScreen(),
                                          withNavBar: false)
                                      .then((value) {
                                      cartBloc.add(GetCartEvent('', context));
                                    });
                            },
                            child: Image.asset(
                              "assets/icons/profile_icon_2.png",
                              height: 8.h,
                            ),
                          ),
                          Text(
                            AppStrings().orders,
                            style: sans12light,
                          )
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          sharedPreferencesService
                                  .getString("loginToken")
                                  .isNotEmpty
                              ? nextScreen(context, AllReturnRequests())
                              : pushScreen(context,
                                      screen: const LoginHomeScreen(),
                                      withNavBar: false)
                                  .then((value) {
                                  cartBloc.add(GetCartEvent('', context));
                                });
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/icons/profile_icon_3.png",
                              height: 8.h,
                            ),
                            Text(
                              AppStrings().returns,
                              style: sans12light,
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          nextScreen(context, VouchersScreen());
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/icons/profile_icon_4.png",
                              height: 8.h,
                            ),
                            Text(
                              AppStrings().vouchers,
                              style: sans12light,
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          sharedPreferencesService
                                  .getString("loginToken")
                                  .isNotEmpty
                              ? nextScreen(context, const SavedCartListScreen())
                              : pushScreen(context,
                                      screen: const LoginHomeScreen(),
                                      withNavBar: false)
                                  .then((value) {
                                  cartBloc.add(GetCartEvent('', context));
                                });
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/icons/profile_icon_1.png",
                              height: 8.h,
                            ),
                            Text(
                              AppStrings().savedCart,
                              style: sans12light,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                size2,
                CustomNameBar(title: AppStrings().myAccount.toUpperCase()),

                ListTile(
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(
                            context,
                            ProfileScreen(
                              navController: tabController,
                            ))
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  title: Padding(
                    padding: EdgeInsets.fromLTRB(1.w, 0, 0, 0),
                    child: Text(
                      AppStrings().profile,
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                  ),
                  leading: Padding(
                    padding: EdgeInsets.fromLTRB(1.w, 0, 0, 0),
                    child: Image.asset(
                      'assets/icons/p1.png',
                      height: 3.h,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
                const Divider(
                  height: 0.1,
                ),
                ListTile(
                  title: Text(
                    AppStrings().addresses,
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(
                            context,
                            AllAdressScreen(
                              fromCart: false,
                            ))
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  leading: Image.asset(
                    'assets/icons/p2.png',
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
                const Divider(
                  height: 0.1,
                ),
                ListTile(
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(context, WishListScreen())
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  title: Text(
                    AppStrings().myWishlist,
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/p5.png',
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
                const Divider(
                  height: 0.1,
                ),
                ListTile(
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(context, const MyRequestsScreen())
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  title: Text(
                    AppStrings().myRequests,
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/p6.png',
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
                const Divider(
                  height: 0.1,
                ),

                ListTile(
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(context, const GdprScreen())
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  title: Text(
                    AppStrings().gdpr,
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/p7.png',
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
                const Divider(
                  height: 0.1,
                ),
                ListTile(
                  onTap: () {
                    sharedPreferencesService.getString("loginToken").isNotEmpty
                        ? nextScreen(context, SettingAccountScreen())
                        : pushScreen(context,
                                screen: const LoginHomeScreen(),
                                withNavBar: false)
                            .then((value) {
                            cartBloc.add(GetCartEvent('', context));
                          });
                  },
                  title: Padding(
                    padding: EdgeInsets.fromLTRB(1.w, 0, 0, 0),
                    child: Text(
                      AppStrings().accountSetting,
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                  ),
                  leading: Padding(
                    padding: EdgeInsets.fromLTRB(1.w, 0, 0, 0),
                    child: Image.asset(
                      'assets/icons/p9.png',
                      height: 3.h,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),

                CustomNameBar(title: "EXPLORE MORE"),

                size3,
                InkWell(
                  onTap: () {
                    nextScreen(context, const FaqsScreen());
                  },
                  child: Container(
                    height: 18.h,
                    padding: padding5,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        'assets/iconsuo/more_banner.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),

                size3,
                Padding(
                  padding: padding5,
                  child: InkWell(
                    onTap: () {
                      nextScreen(context, const FaqsScreen());
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 100.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                          color: AppColors.greenDrak,
                          borderRadius: BorderRadius.circular(1.h)),
                      child: Text(
                        "Sell with eZkrt",
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.kwhite,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
                // color: AppColors.greenDrak),
                size3,
                Container(
                  color: AppColors.kprofileBackgroundColor,
                  width: 100.w,
                  height: 2.h,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      pushScreen(context, screen: const NotificationsScreen());
                    },
                    title: Text(
                      "Notifications",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp1.png',
                      width: 7.w,
                      height: 4.h,
                      errorBuilder: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      _launchUrl(
                          "https://ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                      // _launchUrl(
                      //     "https://b2cclone.ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                    },
                    title: Text(
                      "FAQS",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp2.png',
                      width: 7.w,
                      height: 4.h,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      _launchUrl("${baseUrl}cms&id=3");
                    },
                    title: Text(
                      "Terms & Conditions",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp3.png',
                      width: 7.w,
                      height: 4.h,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      _launchUrl("${baseUrl}cms&id=7");
                    },
                    title: Text(
                      "Privacy Policy",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp4.png',
                      width: 7.w,
                      height: 4.h,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      _launchUrl("${baseUrl}cms&id=11");
                    },
                    title: Text(
                      "Return Policy",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp5.png',
                      width: 7.w,
                      height: 4.h,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      _launchUrl("${baseUrl}cms&id=4");
                    },
                    title: Text(
                      "About us",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp6.png',
                      width: 7.w,
                      height: 4.h,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
                const Divider(
                  height: 0,
                ),
                if (kDebugMode)
                  Padding(
                    padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                    child: ListTile(
                      onTap: () {
                        // tabController.jumpToTab(2);
                        // setState(() {
                        // controller.jumpToTab(2);
                        // });
                        nextScreen(
                          context,
                          const ComingSoonScreen(
                            title: "Test Screen",
                          ),
                        );
                      },
                      title: Text(
                        "Test Screen",
                        style: sans12bold.copyWith(
                          color: AppColors.kgrey77,
                        ),
                      ),
                      leading: Image.asset(
                        'assets/icons/mp6.png',
                        width: 7.w,
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 10.sp,
                      ),
                    ),
                  ),

                CustomNameBar(title: "HELP CENTER"),
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      nextScreen(context, const FaqsScreen());
                    },
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Contact Us",
                          style: sans12bold.copyWith(
                            color: AppColors.kgrey77,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 10.sp,
                          ),
                        ),
                      ],
                    ),
                    leading: Image.asset(
                      'assets/icons/mp7.png',
                      width: 7.w,
                      height: 3.h,
                    ),
                  ),
                ),

                Container(
                  color: AppColors.kprofileBackgroundColor,
                  width: 100.w,
                  height: 1.h,
                ),
                Image.asset(
                  "assets/icons/ezkrt_logo.png",
                  // height: 10.h,
                  // width: 44.w,
                  height: 18.h,
                  // width: 44.w,
                ),

                size2,
                Padding(
                  padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          _launchSocialUrl(
                              'https://www.linkedin.com/company/ezkrt/');
                        },
                        child: Image.asset(
                          Appimages.linkedin_logo,
                          width: 10.w,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _launchSocialUrl(
                              'https://www.facebook.com/ezkrtuae/');
                        },
                        child: Image.asset(
                          Appimages.facebook_logo,
                          width: 10.w,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _launchSocialUrl(
                              'https://www.youtube.com/channel/UCoMLBju864Xb9Yp5uGxCgog');
                        },
                        child: Image.asset(
                          Appimages.youtube_logo,
                          width: 10.w,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _launchSocialUrl('https://www.tiktok.com/@ezkrtae');
                        },
                        child: Image.asset(
                          Appimages.tiktok_logo,
                          width: 10.w,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _launchSocialUrl(
                              'https://www.instagram.com/ezkrtuae/');
                        },
                        child: Image.asset(
                          Appimages.insta_logo,
                          width: 10.w,
                        ),
                      ),
                    ],
                  ),
                ),
                size2,
                const Divider(),
                size2,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "www.ezkrt.com",
                            style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.kgrey77),
                          ),
                          Text(
                            "©${DateTime.now().year} All rights reserved",
                            style: TextStyle(
                                fontSize: 8.sp, color: AppColors.kgrey),
                          ),
                        ],
                      ),
                      size2,
                    ],
                  ),
                ),
              ],
            ),
          ),
          _isLoading
              ? const Positioned.fill(
                  child: BlurryContainer(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                      ],
                    ),
                  ),
                )
              : const Text(''),
        ],
      ),
    ));
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  _launchSocialUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
