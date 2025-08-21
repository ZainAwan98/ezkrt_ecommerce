/*
 * File: account_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/deactivate_account_model.dart';
import 'package:ezkrt/Models/delete_account_model.dart';
import 'package:http/http.dart' as http;

import '../../Models/deletion_reasons_model.dart';
import '../../Utils/getter_setter.dart';
import '../../view/Widgets/expireSessionWidget.dart';

/*
 * File: account_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:07/04/2024
 */

// Your Dart code goes here
class AccountApi {
  final sharedPreferencesService = SharedPreferencesService();

  /* -------------------------------------------------------------------------- */
  /*                           DEACTIVATE ACCOUNT API                           */
  /* -------------------------------------------------------------------------- */

  Future<DeactivateAccountModel> deactivateAccount() async {
    DeactivateAccountModel? deactivateAccountModel;
    try {
      var request =
          http.Request('GET', Uri.parse(baseUrl + deactivateAccountEndpoint));

      request.headers.addAll(ApiHeaders().accountHeaders);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final result = await response.stream.bytesToString();

        deactivateAccountModel = DeactivateAccountModel.fromRawJson(result);
      } else if (response.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        final result = await response.stream.bytesToString();
        deactivateAccountModel = DeactivateAccountModel.fromRawJson(result);
      }
    } catch (e) {}
    return deactivateAccountModel!;
  }

  Future<DeleteAccountModel> deleteMyAccount(String reason) async {
    DeleteAccountModel? deleteAccountModel;

    var request = http.MultipartRequest(
      'POST',
      Uri.parse(baseUrl + deleteAccountEndpoint),
    );
    request.fields.addAll({'reason': reason});

    request.headers.addAll(ApiHeaders().deleteAccountHeaders);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      final result = await response.stream.bytesToString();
      deleteAccountModel = DeleteAccountModel.fromRawJson(result);
    } else {
      final result = await response.stream.bytesToString();
      deleteAccountModel = DeleteAccountModel.fromRawJson(result);
    }
    return deleteAccountModel;
  }

  /* -------------------------------------------------------------------------- */
  /*                             ACCOUNT DELETE API                             */
  /* -------------------------------------------------------------------------- */

  getDeleteReasons() async {
    AccountDeletionReasonsModel? accountDeletionreasons;
    try {
      var request =
          http.Request('GET', Uri.parse(baseUrl + getDeleteReasonsEndpoint));

      request.headers.addAll(ApiHeaders().profileHeaders);

      http.StreamedResponse response = await request.send();

      final result = await response.stream.bytesToString();
      accountDeletionreasons = AccountDeletionReasonsModel.fromRawJson(result);
    } catch (e) {}
    return accountDeletionreasons;
  }
}
