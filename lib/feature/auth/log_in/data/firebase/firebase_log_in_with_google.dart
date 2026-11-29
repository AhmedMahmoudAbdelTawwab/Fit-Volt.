import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_volt/core/constant/on_exception_method.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseLogInWithGoogle {
  Future<FireBaseResult<bool>> logInWithGoogle() async {
    final GoogleSignIn googleLogInInstance = GoogleSignIn.instance;
    try {
      await googleLogInInstance.initialize();
      final GoogleSignInAccount googleAccount = await googleLogInInstance
          .authenticate();
      final GoogleSignInAuthentication googleUser =
          await googleAccount.authentication;
      final String? idToken = googleUser.idToken;
      final OAuthCredential credential = await GoogleAuthProvider.credential(
        idToken: idToken,
      );

      final firebaseCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      final bool user =
          firebaseCredential.additionalUserInfo?.isNewUser ?? false;
      if (user == true) {
        return FireBaseError<bool>("user not signed please sign up first ");
      } else {
        return FireBaseSuccess<bool>(true);
      }
    } catch (e) {
      final message = FirebaseErrorHandler.getMessage(e);
      return FireBaseError<bool>(message);
    }
  }
}
