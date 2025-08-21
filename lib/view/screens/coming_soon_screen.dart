/*
 * File: coming_soon_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

import 'package:ezkrt/Utils/text_styles.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/controller_singelton.dart';

class ComingSoonScreen extends StatefulWidget {
  final String title;

  const ComingSoonScreen({
    super.key,
    required this.title,
  });

  @override
  State<ComingSoonScreen> createState() => _ComingSoonScreenState();
}

class _ComingSoonScreenState extends State<ComingSoonScreen> {
  final controller = persistentTabControllerSingleton.controller;

  bool switchVal = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(widget.title, style: sans12light),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ListTile(
                title: const Text("Dark Mode"),
                trailing: Switch(
                    value: switchVal,
                    onChanged: (s) {
                      setState(() {
                        switchVal = !switchVal;
                      });
                    }),
              ),
              const ListTile(
                title: Text("App Version: 0.0.8"),
              ),
              const ListTile(
                title: Text("App Version: 0.0.8"),
              ),
              ListTile(
                title: Text(
                    "User Installtion Body is: ${sharedPreferencesService.getString('installationBody')}"),
              ),
              ListTile(
                title: Text(
                    "User Login Token is: ${sharedPreferencesService.getString('loginToken')}"),
              ),
              ListTile(
                  title: Text(
                      "your Installation Id is: ${sharedPreferencesService.getString('installationId')}")),
              ListTile(
                  title: Text(
                      "your Cart Id is: ${sharedPreferencesService.getString('cart_Id')}")),
              ListTile(
                  title: Text(
                      "your Firebase Id is: ${sharedPreferencesService.getString('device_Id')}")),
              ElevatedButton(
                  onPressed: () {
                    sharedPreferencesService.removeString('loginToken');
                    sharedPreferencesService.removeString('name');
                    setState(() {});
                  },
                  child: Text("Clear Token", style: sans12light)),
              ElevatedButton(
                  onPressed: () {
                    sharedPreferencesService.removeString('cart_Id');
                    sharedPreferencesService.removeString('cookies');
                    setState(() {});
                    // log(sharedPreferencesService.getString('cartId').toString());
                  },
                  child: Text("Clean Cart ID", style: sans12light)),
              ElevatedButton(
                  onPressed: () {
                    sharedPreferencesService.removeString('installationId');
                    setState(() {});
                  },
                  child: Text("Clean installation ID", style: sans12light)),
              ElevatedButton(
                  onPressed: () {
                    FirebaseCrashlytics.instance
                        .setCustomKey('example', 'flutterfire');
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text(
                          'Custom Key "example: flutterfire" has been set \n'
                          'Key will appear in Firebase Console once an error has been reported.'),
                      duration: Duration(seconds: 5),
                    ));
                  },
                  child: Text("Crashlytics", style: sans12light)),
              ElevatedButton(
                  onPressed: () {
                    setState(() {
                      controller.jumpToTab(2);
                    });
                  },
                  child: Text("Exception", style: sans12light)),
              ElevatedButton(
                  onPressed: () {},
                  child: Text("Model Test", style: sans12light)),
            ],
          ),
        ));
  }
}
