import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_volt/core/constant/on_exception_method.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseLogInWithFacebook {
  Future<FireBaseResult<bool>> logInWithFacebool() async {
    final FacebookAuth _facebookInstance = FacebookAuth.instance;
    final FirebaseAuth _firebaseAuthInstance = FirebaseAuth.instance;

    try {
      final LoginResult loginResult = await _facebookInstance.login();
      if (loginResult.status == LoginStatus.success) {
        final AccessToken? accessToken = loginResult.accessToken;
        if (accessToken == null) {
          return FireBaseError<bool>("error in access token");
        } else {
          final OAuthCredential facebookCredrntial =
              FacebookAuthProvider.credential(accessToken.tokenString);
          final credential = await _firebaseAuthInstance.signInWithCredential(
            facebookCredrntial,
          );
          final bool user = credential.additionalUserInfo?.isNewUser ?? false;
          if (user == true) {
            return FireBaseError<bool>("user not signed please sign up first ");
          } else {
            return FireBaseSuccess<bool>(true);
          }
        }
      } else {
        return FireBaseError<bool>("Bad request");
      }
    } catch (e) {
      String message = FirebaseErrorHandler.getMessage(e);
      return FireBaseError<bool>(message);
    }
  }
}
