import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/app_colors.dart';

class PaymentStatus extends StatefulWidget {
  final String resp;

  const PaymentStatus({super.key, required this.resp});

  @override
  _PaymentStatusState createState() => _PaymentStatusState();
}

class _PaymentStatusState extends State<PaymentStatus> {
  Future<bool> _onWillPop() async {
    // Navigator.of(context).pushAndRemoveUntil<bool>(
    //     MaterialPageRoute(builder: (context) => const CCHomePage()),
    //     (Route<dynamic> route) => false);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              "Payment Status",
              style: sans12light,
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    widget.resp,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.blackLight,
                      fontFamily: 'Calibri',
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
