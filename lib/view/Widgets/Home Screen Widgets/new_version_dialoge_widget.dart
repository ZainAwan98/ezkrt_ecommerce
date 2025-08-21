import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:new_version_plus/new_version_plus.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Registration/blue_rectangle_button2.dart';

class NewVersionUpdateWidget {
  Future showUpdateDialog(
      String title, String message, String appStoreLink, context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.kwhite,
          surfaceTintColor: AppColors.kwhite,

          title: Text(
            title,
            textAlign: TextAlign.center,
            style:
                TextStyle(color: AppColors.kred, fontWeight: FontWeight.bold),
          ), // Title of the alert dialog
          content: Column(
            mainAxisSize: MainAxisSize
                .min, // Ensures the dialog takes up the minimum space
            children: [
              Image.asset(
                "assets/iconsuo/app_update_dialog.png",
                height: 15.h,
              ),

              const SizedBox(
                  height: 10), // Spacing between the divider and description
              Text(
                message,
                style: TextStyle(color: AppColors.kgrey77, fontSize: 10.sp),
              ),
              const SizedBox(height: 10), // Description
              BlueRectangleButton2(
                  ontap: () async {
                    if (await canLaunchUrl(Uri.parse(appStoreLink))) {
                      await launchUrl(
                          Uri.parse(appStoreLink)); // Launch the URL
                    } else {
                      throw 'Could not launch $appStoreLink';
                    }
                    Navigator.of(context)
                        .pop(); // Close the dialog after launching
                  },
                  title: "UPDATE NOW",
                  color: AppColors.kred),
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: AppColors.kgrey77),
                  ))
            ],
          ),
        );
      },
    );
  }

  advancedStatusCheck(NewVersionPlus newVersion, context) async {
    final status = await newVersion.getVersionStatus();
    if (status != null) {
      if (status.canUpdate) {
        showUpdateDialog(
            'New Version Available ',
            'We’re excited to announce the latest version of the app is now available. This update brings new features, performance improvements, and bug fixes to enhance your experience.',
            status.appStoreLink,
            context);
        // return newVersion.showUpdateDialog(
        //   context: context,
        //   versionStatus: status,
        //   dialogTitle: 'New Update Available ',
        //   dialogText: 'It is Mandatory to update application with new Version',
        //   launchModeVersion: LaunchModeVersion.external,
        //   allowDismissal: false,
        // );
      }
    }
  }
}
