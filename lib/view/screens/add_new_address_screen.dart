/*
 * File: add_new_address_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date: 04/10/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:easy_dropdown2/easy_dropdown2.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/address_api.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/regisration_countries_info_api.dart';
import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Models/regions_resonse_model.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/view/screens/all_addressess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Bloc/send OTP Bloc/send_otp_bloc.dart';
import '../../Models/address_list_model.dart';
import '../../Models/emirates_response_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import 'otp_screen.dart';

class NewAddressScreen extends StatefulWidget {
  Address? address;
  String? cartId;
  bool fromCart;
  String? addressType;
  final String title;

  NewAddressScreen(
      {super.key,
      required this.title,
      this.address,
      this.addressType,
      this.cartId,
      required this.fromCart});

  @override
  State<NewAddressScreen> createState() => _NewAddressScreenState();
}

class _NewAddressScreenState extends State<NewAddressScreen> {
  EmiratesResponseModel emiratesResponseModel = EmiratesResponseModel();

  RegionsResponseModel regionsResponseModel = RegionsResponseModel();

  RegistrationCountries registrationCountries = RegistrationCountries();

  AddressesBloc addressesBloc = AddressesBloc();

  final SendOtpBloc _sendOtpBloc = SendOtpBloc();

  TextEditingController firstName = TextEditingController();

  TextEditingController lastName = TextEditingController();

  TextEditingController address = TextEditingController();

  TextEditingController mobile = TextEditingController();

  List<Emirate> emiratesList = [];

  List<Region> regionsList = [];

  int emirateId = 1;

  String regionId = '0';
  String selectedRegions = "2";

  String selectedEmirate = "2";
  bool _isLoading = false;


  Future<void> fetchEmirate() async {
    try {
      emiratesResponseModel = await registrationCountries.getEmirates();

      for (int i = 0; i < emiratesResponseModel.data!.emirates!.length; i++) {
        emiratesList.add(emiratesResponseModel.data!.emirates![i]);
      }

      if (widget.title == "EDIT YOUR ADDRESS") {
        setState(() {
          selectedEmirate = widget.address!.emirate.toString();
        });
      } else {
        setState(() {
          selectedEmirate =
              emiratesList.firstWhere((element) => element.id == "1").name ??
                  "Sharjah";
        });
      }
    } catch (e) {
      log("error:$e");
    }
  }

  List<Region> removeDuplicateNames(List<Region> inputList) {
    // Use a Set to keep track of unique names
    Set<String> uniqueNames = <String>{};

    // Create a filtered list
    List<Region> filteredList = [];

    for (Region region in inputList) {
      // Check if the name is not already in the Set
      if (!uniqueNames.contains(region.name)) {
        // Add the name to the Set and the region to the filtered list
        uniqueNames.add(region.name!);
        filteredList.add(region);
      }
    }

    return filteredList;
  }

  Future<void> fetchRegion() async {
    regionsList.clear();

    try {
      log(emirateId.toString());

      if (widget.title == "EDIT YOUR ADDRESS") {
        emirateId = int.parse(emiratesList
                .firstWhere(
                    (element) => element.name == widget.address!.emirate)
                .id ??
            "0");

        regionsResponseModel =
            await registrationCountries.getRegions(emirateId.toString());
      } else {
        regionsResponseModel =
            await registrationCountries.getRegions(emirateId.toString());
      }
      setState(() {
        for (int i = 0; i < regionsResponseModel.data!.regions!.length; i++) {
          regionsList.add(regionsResponseModel.data!.regions![i]);
        }
        regionsList = removeDuplicateNames(regionsList);
        List<Region> uniqueList = regionsList.toSet().toList();
        regionsList = uniqueList;
        // log(regionsResponseModel.data!.regions![i].name.toString());
      });

      if (widget.title == "EDIT YOUR ADDRESS") {
        selectedEmirate = widget.address!.emirate.toString();

        emirateId = int.parse(emiratesList
                .firstWhere(
                    (element) => element.name == widget.address!.emirate)
                .id ??
            "0");
        regionId = regionsList
                .firstWhere((element) => element.name == widget.address!.region)
                .id ??
            "0";
        setState(() {
          selectedRegions = widget.address!.region.toString();
        });
      } else {
        setState(() {
          selectedRegions = regionsList[0].name.toString();

          regionId = regionsList[0].id.toString();
        });
      }
    } catch (e) {
      log("error:$e");
    }
  }

  Future<void> fetchRegionOnSelector() async {
    regionsList.clear();

    try {
      log(emirateId.toString());

      regionsResponseModel =
          await registrationCountries.getRegions(emirateId.toString());

      setState(() {
        for (int i = 0; i < regionsResponseModel.data!.regions!.length; i++) {
          regionsList.add(regionsResponseModel.data!.regions![i]);
        }
        regionsList = removeDuplicateNames(regionsList);
        List<Region> uniqueList = regionsList.toSet().toList();
        regionsList = uniqueList;
        // log(regionsResponseModel.data!.regions![i].name.toString());
      });

      setState(() {
        selectedRegions = regionsList[0].name.toString();

        regionId = regionsList[0].id.toString();
      });
    } catch (e) {
      log("error:$e");
    }
  }

  @override
  void initState() {
    if (widget.title == "EDIT YOUR ADDRESS".toUpperCase()) {
      fetchEmirate().then((_) => fetchRegion());

      firstName.text = widget.address!.firstname.toString();

      lastName.text = widget.address!.lastname.toString();

      address.text = widget.address!.address.toString();

      mobile.text = widget.address!.phonenumber.toString();

      selectedEmirate = widget.address!.emirate.toString();

      selectedRegions = widget.address!.region.toString();
    } else {
      fetchEmirate().then((_) => fetchRegion());
    }

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: Stack(
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          // Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: 5.h,
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Image.asset(
                        "assets/icons/ezkrt_logo.png",
                        height: 6.h,
                      ),
                    ],
                  ),
                ),
                size2,
                CustomNameBar(
                  title: widget.title.toUpperCase(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        size2,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Enter Address",
                                style: sans12bold,
                              ),
                              TextField(
                                style: sans12,
                                controller: address,
                                onSubmitted: (val) {
                                  if (val == "abc") {}
                                },
                                decoration: const InputDecoration(
                                  isDense: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        size2,
                        regionsResponseModel.data != null
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Select Emirates ",
                                          style: sans12bold,
                                        ),
                                        DropdownButton<String>(
                                          value: selectedEmirate,
                                          dropdownColor: AppColors.white,
                                          onChanged: (newValue) {
                                            setState(() {
                                              selectedEmirate = newValue!;

                                              emirateId = int.parse(emiratesList
                                                  .firstWhere((element) =>
                                                      element.name == newValue)
                                                  .id!);

                                              log(emirateId.toString());
                                            });

                                            fetchRegionOnSelector();
                                          },
                                          items: emiratesList
                                              .map<DropdownMenuItem<String>>(
                                                  (s) {
                                            return DropdownMenuItem<String>(
                                              value: s.name,
                                              child: Text(
                                                s.name.toString(),
                                                style: sans12light,
                                              ),
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Select Region",
                                          style: sans12bold,
                                        ),
                                        DropdownButton<String>(
                                          dropdownColor: AppColors.white,
                                          value: selectedRegions,
                                          onChanged: (newValue) {
                                            setState(() {
                                              selectedRegions = newValue!;

                                              regionId = regionsList
                                                  .firstWhere((element) =>
                                                      element.name == newValue)
                                                  .id!;

                                              // log(emirateId.toString());
                                            });
                                          },
                                          items: regionsList
                                              .map<DropdownMenuItem<String>>(
                                                  (s) {
                                            return DropdownMenuItem<String>(
                                              value: s.name,
                                              child: SizedBox(
                                                  width: 80.w,
                                                  child: Text(
                                                    s.name.toString(),
                                                    style: sans12light,
                                                  )),
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )
                            : const CircularProgressIndicator(),
                        size2,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(
                            "Personal Information",
                            style: sans12bold,
                          ),
                        ),
                        size1,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(
                            "First Name",
                            style: sans12light,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: TextField(
                            style: sans12,
                            controller: firstName,
                            onSubmitted: (val) {
                              if (val == "abc") {}
                            },
                            decoration: const InputDecoration(
                              isDense: true,
                            ),
                          ),
                        ),
                        size2,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(
                            "Last Name",
                            style: sans12light,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: TextField(
                            style: sans12,
                            controller: lastName,
                            onSubmitted: (val) {
                              if (val == "abc") {}
                            },
                            decoration: const InputDecoration(
                              isDense: true,
                            ),
                          ),
                        ),
                        size2,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(
                            "Mobile Number",
                            style: sans12light,
                          ),
                        ),
                        Padding(
                          padding: padding5,
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/flag.png',
                                height: 3.h,
                              ),
                              Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 5.w),
                                  child: TextField(
                                    style: sans12,
                                    controller: mobile,
                                    keyboardType: TextInputType.number,
                                    maxLength: 9,
                                    scrollPadding: EdgeInsets.zero,
                                    onSubmitted: (val) {
                                      if (val == "abc") {}
                                    },
                                    decoration: InputDecoration(

                                        // isDense: true,

                                        contentPadding:
                                            const EdgeInsets.fromLTRB(
                                                8, 16, 8, 0),
                                        hintStyle: sans9,

                                        // hintStyle: TextStyle(color: AppColors.kgrey),

                                        focusedErrorBorder:
                                            UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: AppColors.kred)),
                                        focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.kgrey)),
                                        errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.kred)),
                                        prefixText: "+971",
                                        prefixStyle: sans12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        size5,
                        Padding(
                          padding: EdgeInsets.only(bottom: 3.h),
                          child: Center(
                            child: BlueRectangleButton2(
                                ontap: () {
                                  FocusScope.of(context).unfocus();
                                  String shouldAddEvent = verifyDetails();

                                  if (shouldAddEvent == 'Approved') {
                                    AddressApi().addressPhoneVerified({
                                      'phone_number': mobile.text
                                    }).then((value) {
                                      if (widget.title ==
                                          "EDIT YOUR ADDRESS".toUpperCase()) {
                                        if (value.status == 200) {
                                          setState(() {
                                            _isLoading = true;
                                          });
                                          addressesBloc.add(AddNewAddress({
                                            'firstname': firstName.text,
                                            'lastname': lastName.text,
                                            'id_country': '217',
                                            'phonenumber': mobile.text,
                                            'address': address.text,
                                            'city': selectedEmirate,
                                            'id_emirate': '$emirateId',
                                            'id_region': regionId,
                                            'title': 'Home Address',
                                            'id_address':
                                                '${widget.address!.idAddress}'
                                          }));
                                        } else if (value.status == 422) {
                                          _sendOtpBloc.add(SendOTPNow(
                                              phone: mobile.text,
                                              countryId: '217',
                                              type: 'address'));
                                          pushScreen(
                                              withNavBar: true,
                                              context,
                                              screen: OTPScreen(
                                                  phoneNumber: mobile.text,
                                                  body: {
                                                    'firstname': firstName.text,
                                                    'lastname': lastName.text,
                                                    'id_country': '217',
                                                    'phonenumber': mobile.text,
                                                    'address': address.text,
                                                    'city': selectedEmirate,
                                                    'id_emirate': '$emirateId',
                                                    'id_region': regionId,
                                                    'title': 'Home Address',
                                                    'id_address':
                                                        '${widget.address!.idAddress}'
                                                  },
                                                  type: 'address'));
                                        }
                                      } else if (widget.title ==
                                          "ADD NEW ADDRESS") {
                                        setState(() {
                                          _isLoading = true;
                                        });

                                        /* -------------------------------------------------------------------------- */
                                        /*                          PHONE NUMBER NOT VERIFIED                         */
                                        /* -------------------------------------------------------------------------- */
                                        if (value.status == 422) {
                                          _sendOtpBloc.add(SendOTPNow(
                                              phone: mobile.text,
                                              countryId: '217',
                                              type: 'address'));
                                          pushScreen(
                                              withNavBar: true,
                                              context,
                                              screen: OTPScreen(
                                                  phoneNumber: mobile.text,
                                                  body: {
                                                    'firstname': firstName.text,
                                                    'lastname': lastName.text,
                                                    'id_country': '217',
                                                    'phonenumber': mobile.text,
                                                    'address': address.text,
                                                    'city': selectedEmirate,
                                                    'id_emirate': '$emirateId',
                                                    'id_region': regionId,
                                                    'title': 'Home Address'
                                                  },
                                                  type: 'address'));
                                        }
                                        /* -------------------------------------------------------------------------- */
                                        /*                         PHONE Number Verified Code                         */
                                        /* -------------------------------------------------------------------------- */

                                        else if (value.status == 200) {
                                          addressesBloc.add(
                                            AddNewAddress({
                                              'firstname': firstName.text,
                                              'lastname': lastName.text,
                                              'id_country': '217',
                                              'phonenumber': mobile.text,
                                              'address': address.text,
                                              'city': selectedEmirate,
                                              'id_emirate': '$emirateId',
                                              'id_region': regionId,
                                              'title': 'Home Address'
                                            }),
                                          );
                                        }
                                      }
                                    });
                                  } else {
                                    setState(() {
                                      _isLoading = false;
                                    });
                                    ShowSnackBar.showSnackBar(
                                        context, shouldAddEvent);
                                  }
                                },
                                title: "Save Address",
                                color: AppColors.kEmailButtonBlue),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                BlocListener<AddressesBloc, AddressesBlocState>(
                  bloc: addressesBloc,
                  listener: (context, state) {
                    FocusScope.of(context).unfocus();

                    if (state is NewAddressesBlocSuccess) {
                      setState(() {
                        _isLoading = false;
                      });
                      Navigator.popUntil(
                        context,
                        (route) {
                          return route.isFirst;
                        },
                      );
                      pushScreen(
                        context,
                        withNavBar: true,
                        screen: AllAdressScreen(
                          fromCart: widget.fromCart,
                          addressType: widget.addressType,
                          cartId: widget.cartId,
                        ),
                      );
                      addressesBloc.add(
                        GetAddressList(context),
                      );
                    } else if (state is AddressesBlocError) {
                      setState(() {
                        _isLoading = false;
                      });
                      ShowSnackBar.showSnackBar(context, state.error);
                    }
                  },
                  child: Container(),
                ),
              ]),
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
        ),
      ),
    );
  }

  String verifyDetails() {
    String toReturn = '';
    if (firstName.text.isEmpty) {
      toReturn = 'Please enter firstname';
    } else if (lastName.text.isEmpty) {
      toReturn = 'Please enter lastname';
    } else if (mobile.text.isEmpty) {
      toReturn = 'Please enter mobile number';
    } else if (mobile.text.length < 9) {
      toReturn = 'Please enter a valid mobile number';
    } else if (address.text.isEmpty) {
      toReturn = 'Please enter address';
    } else {
      toReturn = 'Approved';
    }
    return toReturn;
  }
}
