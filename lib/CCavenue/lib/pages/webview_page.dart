/*
 * File: webview_page.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Bloc/Order%20Bloc/order_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Api Services/api_urls.dart';
import '../../../Utils/app_logs.dart';
import '../../../Utils/navigation_funtions.dart';
import '../../../view/screens/Order_update_status.dart';
import '../../../view/screens/order_failed.dart';

class WebviewPage extends StatefulWidget {
  final String cartId;
  final String accessCode;
  final String encValue;

  final String paymentUrl;

  // final PaymentData? data;
  const WebviewPage({
    super.key,
    // this.data,
    required this.paymentUrl,
    required this.accessCode,
    required this.encValue,
    required this.cartId,
  });

  @override
  _WebviewPageState createState() => _WebviewPageState();
}

class _WebviewPageState extends State<WebviewPage> {
  final controller = persistentTabControllerSingleton.controller;
  OrderBloc orderBloc = OrderBloc();
  bool loading = true;
  late InAppWebViewController _webViewController;

  @override
  void initState() {
    super.initState();
  }

  Future<bool> _onWillPop() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shadowColor:
                Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
            content: Text(
              'Do you want to cancel this transaction ?',
              style: sans12light,
            ),
            actions: <Widget>[
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'No',
                  style: sans12light,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Yes',
                  style: sans12light,
                ),
              ),
            ],
          ),
        )) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: BlocListener<OrderBloc, OrderState>(
                  bloc: orderBloc,
                  listener: (context, state) {
                    if (state is UpdateOrderStatusSuccess) {
                      // Navigator.of(context);
                      if (state.updateOrderStatusModel.data!.orderDetail!
                              .isPaymentSuccess ==
                          true) {
                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                        nextScreen(
                                context,
                                OrderUpdateStatusScreen(
                                    updateOrderStatusModel:
                                        state.updateOrderStatusModel))
                            .then((value) {
                          setState(() {
                            controller.jumpToTab(0);
                          });
                        });
                      } else {
                        sharedPreferencesService.removeString('cart_Id');
                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                        nextScreen(context, const OrderFailed());
                      }
                    }
                  },
                  child: InAppWebView(
                    initialData: InAppWebViewInitialData(data: _loadHTML()),
                    onWebViewCreated: (controller) async {},
                    onLoadStart: (controller, url) async {
                      setState(() {});
                    },
                    onPermissionRequest: (controller, request) async {
                      return PermissionResponse(
                          resources: request.resources,
                          action: PermissionResponseAction.GRANT);
                    },
                    onLoadStop: (controller, url) async {
                      setState(() {
                        loading = false;
                      });

                      AppLogs.debugPrint("Url is + $url");

                      var html = await controller.evaluateJavascript(
                          source:
                              "window.document.getElementsByTagName('html')[0].outerHTML;");

                      if (url.toString().split('?').first ==
                          // "https://stage.ezkrt.com/module/ccavenue/transactionStatus"
                          // "https://b2cclone.ezkrt.com/module/ccavenue/transactionStatus"
                          "https://ezkrt.com/module/ccavenue/transactionStatus") {
                        sharedPreferencesService.removeString('cart_Id');
                        orderBloc.add(
                          UpdateOrderStatusEvent(widget.cartId),
                        );
                      }
                    },
                    onReceivedError: (controller, request, error) {},
                    onProgressChanged: (controller, progress) {
                      if (progress == 100) {}
                      setState(() {});
                    },
                    onUpdateVisitedHistory: (controller, url, isReload) {
                      setState(() {});
                    },
                    onConsoleMessage: (controller, consoleMessage) {
                      AppLogs.print(consoleMessage.toString());
                    },
                  ),
                )),
            (loading)
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : const Center(),
          ],
        ),
      ),
    );
  }

  String _loadHTML() {
    const url = ccAvenue_payment_url;
    const command = "initiateTransaction";

    String html =
        "<html> <head><meta name='viewport' content='width=device-width, initial-scale=1.0'></head> <body onload='document.f.submit();'> <form id='f' name='f' method='post' action='$url'><input type='hidden' name='command' value='$command'/><input type='hidden' name='encRequest' value='${widget.encValue}' /><input  type='hidden' name='access_code' value='${widget.accessCode}' /> </form> </body> </html>";

    return html;
  }
}
