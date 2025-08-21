/*
 * File: contact_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:convert';
import 'dart:developer';

import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Bloc/Contact%20Bloc/contact_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:sizer/sizer.dart';

import '../../Api Services/api_urls.dart';
import '../../Models/contact_department_model.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _commentController =
      TextEditingController(text: '');
  final TextEditingController _subjectController =
      TextEditingController(text: '');
  final TextEditingController _emailController =
      TextEditingController(text: '');
  ContactBloc contactBloc = ContactBloc();
  // final OrderReturnBloc orderReturnBloc = OrderReturnBloc();
  AddressesBloc addressesBloc = AddressesBloc();
  String idContact = '1';

  String deptValue = '0';
  final List<ContactObject> _addresses = [];
  ContactDepartmentModel contactDepartmentModel = ContactDepartmentModel();

  getDepartment() async {
    var headers = {
      'Installation-Id': 'zWs3g4Olm23w9MUd6513db2c0b092',
      'Content-Type': 'application/json',
      'Authorization': 'Basic ZXprcnRhZG1pbjpJITJrMlF6Mm85',
    };
    var request = http.Request('GET', Uri.parse('${baseUrl}contact-object'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var result = await response.stream.bytesToString();
      log(result.toString());
      setState(() {
        contactDepartmentModel =
            ContactDepartmentModel.fromJson(jsonDecode(result));
        deptValue =
            contactDepartmentModel.data!.contactObjects![0].name.toString();
        idContact = contactDepartmentModel.data!.contactObjects![0].idContact
            .toString();
        for (int i = 0;
            i < contactDepartmentModel.data!.contactObjects!.length;
            i++) {
          _addresses.add(contactDepartmentModel.data!.contactObjects![i]);
        }
      });
    } else {
      log(response.reasonPhrase.toString());
    }
  }

  @override
  void initState() {
    getDepartment();
    super.initState();
  }

  @override
  void dispose() {
    _commentController.dispose();
    _subjectController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.kwhite,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LogoAndBackWidget(),
              size2,

              // Title
              CustomNameBar(title: "Contact".toUpperCase()),
              // Container(
              //   alignment: Alignment.center,
              //   color: AppColors.kprofileBackgroundColor,
              //   width: 100.w,
              //   height: 5.h,
              //   child: Row(
              //     children: [
              //       Padding(
              //         padding: padding5,
              //         child: Text(
              //           "Contact".toUpperCase(),
              //           style: sans12bold,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              size1,
              Row(
                children: [
                  Padding(
                    padding: padding5,
                    child: RichText(
                      text: TextSpan(
                        text: 'Please choose a reason',
                        style: sans12bold,
                        children: [
                          TextSpan(
                            text: ' *',
                            style: sans12bold.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              size1,
              contactDepartmentModel.data == null
                  ? const SizedBox()
                  : Padding(
                      padding: padding5,
                      child: DropdownButton<String>(
                        value: deptValue,
                        onChanged: (newValue) {
                          setState(() {
                            deptValue = newValue!;
                            for (var element in _addresses) {
                              if (element.name == newValue) {
                                idContact = element.idContact.toString();
                              }
                            }
                          });
                        },
                        items: contactDepartmentModel.data!.contactObjects!
                            .map<DropdownMenuItem<String>>((s) {
                          return DropdownMenuItem<String>(
                            value: s.name.toString(),
                            child: SizedBox(
                                width: 50.w, child: Text(s.name.toString())),
                          );
                        }).toList(),
                      ),
                    ),

              size1,
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                    child: RichText(
                      text: TextSpan(
                        text: 'Email',
                        style: sans12bold,
                        children: [
                          TextSpan(
                            text: ' *',
                            style: sans12bold.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              size2,
              buildTextField(
                controller: _emailController,
                isMultiline: false,
              ),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                    child: RichText(
                      text: TextSpan(
                        text: 'Subject',
                        style: sans12bold,
                        children: [
                          TextSpan(
                            text: ' *',
                            style: sans12bold.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              size2,
              buildTextField(
                controller: _subjectController,
                isMultiline: false,
              ),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                    child: RichText(
                      text: TextSpan(
                        text: 'Message',
                        style: sans12bold,
                        children: [
                          TextSpan(
                            text: ' *',
                            style: sans12bold.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              size2,
              buildTextField(
                controller: _commentController,
                isMultiline: true,
              ),
              size1,

              BlocListener<ContactBloc, ContactState>(
                bloc: contactBloc,
                listener: (context, state) {
                  if (state is ContactSuccess) {
                    ShowSnackBar.showSnackBar(
                        context, state.authResponseModel.message.toString());
                  } else if (state is ContactError) {
                    ShowSnackBar.showSnackBar(context, state.error);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: BlueRectangleButton2(
                      ontap: () {
                        if (_emailController.text.isEmpty ||
                            _subjectController.text.isEmpty ||
                            _commentController.text.isEmpty) {
                          ShowSnackBar.showSnackBar(
                              context, "Please Enter all the fields");
                        } else {
                          contactBloc.add(SubmitContact({
                            'id_contact': idContact,
                            'email': _emailController.text,
                            'subject': _subjectController.text,
                            'message': _commentController.text,
                          }));
                        }
                      },
                      title: 'Continue',
                      color: AppColors.kred),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildTextField({
  TextEditingController? controller,
  String label = '',
  bool isMultiline = false,
  bool isDropdown = false,
  List<String>? dropdownItems,
  ValueChanged<String>? onDropdownItemSelected,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    child: SizedBox(
      height: isMultiline ? 15.h : 7.h,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.grey.withOpacity(0.2),
        ),
        child: isDropdown
            ? TextField(
                readOnly: true,
                controller: controller,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                  suffixIcon: PopupMenuButton<String>(
                    icon: Icon(
                      Icons.arrow_drop_down,
                      size: 10.sp,
                    ),
                    onSelected: onDropdownItemSelected,
                    itemBuilder: (BuildContext context) {
                      return dropdownItems!.map((String address) {
                        return PopupMenuItem<String>(
                          value: address,
                          child: Column(
                            children: [
                              Text(
                                address,
                                style: sans12light,
                              ),
                              const Divider(),
                            ],
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
              )
            : TextField(
                controller: controller,
                maxLines: isMultiline ? 5 : 1,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                ),
              ),
      ),
    ),
  );
}

Widget filterRadio(String text, bool isChecked, int index) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    child: Row(
      children: [
        InkWell(
          onTap: () {},
          child: Container(
            height: 6.h,
            width: 6.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.black,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                decoration: BoxDecoration(
                  color: isChecked ? Colors.blue : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 4.w,
        ),
        Text(
          text,
          style: sans10light,
        ),
      ],
    ),
  );
}
