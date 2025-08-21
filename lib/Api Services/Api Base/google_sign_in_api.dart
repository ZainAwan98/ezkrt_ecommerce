/* -------------------------------------------------------------------------- */
/*------------------------ Create By Mubashir: March 2023 ------------------- */
/* -------------------- Last Modified By: Mubashir Nawaz -------------------- */
/* ----------------------------- Date: 21/10/2024 ---------------------------- */
/* -------------------------------------------------------------------------- */
import 'package:ezkrt/Utils/app_logs.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleLogin {
  GoogleSignInAccount? currentUser;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  // Future<GoogleSignInAccount?> handleSignIn() async {
  handleSignIn() async {
    try {
      var result = await _googleSignIn.signIn();
      if (result != null) {
        currentUser = result;

        AppLogs.applog("", result.displayName.toString());
        AppLogs.applog("", result.email.toString());
        AppLogs.applog("", result.id.toString());
        AppLogs.applog("", result.photoUrl.toString());
        AppLogs.applog("", result.serverAuthCode.toString());

        return result;
      } else {
        AppLogs.applog("", result!.serverAuthCode.toString());
      }
    } catch (error) {
      AppLogs.applog("Error is", " $error");
    }
    return currentUser;

    // return null;
  }

  Future<void> handleSignOut() => _googleSignIn.signOut();
}
