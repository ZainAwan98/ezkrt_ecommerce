/*
 * File: create_wishlist_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class CreateWishlistScreen extends StatefulWidget {
  const CreateWishlistScreen({super.key});

  @override
  State<CreateWishlistScreen> createState() => _CreateWishlistScreenState();
}

class _CreateWishlistScreenState extends State<CreateWishlistScreen> {
  TextEditingController controller = TextEditingController();
  WishlishtBloc createwishlishtBloc = WishlishtBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text(
        "Add new Wishlist",
        style: sans12light,
      )),
      body: Column(children: [
        SizedBox(
          height: 10.h,
        ),
        TextField(
          controller: controller,
        ),
        BlocListener<WishlishtBloc, WishlistState>(
          bloc: createwishlishtBloc,
          listener: (context, state) {
            log("this is $state");
            if (state is CreateWishlistSuccess) {
              createwishlishtBloc.add(GetWishList());
            }
          },
          child: ElevatedButton(
              onPressed: () {
                createwishlishtBloc.add(CreateWishlist(controller.text));
              },
              child: Text(
                "Create WishLists",
                style: sans12light,
              )),
        )
      ]),
    );
  }
}
