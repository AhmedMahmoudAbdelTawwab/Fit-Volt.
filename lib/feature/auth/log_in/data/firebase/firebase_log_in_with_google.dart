import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseLogInWithGoogle {
  Future<FireBaseResult<bool>> logInWithGoogle() async {
    final GoogleSignIn googleSignInInstance = GoogleSignIn.instance;
    try {
      await googleSignInInstance.initialize();
      final GoogleSignInAccount googleAccount = await googleSignInInstance
          .authenticate();
      final GoogleSignInAuthentication googleUser =
          await googleAccount.authentication;
      final String? idToken = googleUser.idToken;
      final OAuthCredential credential = await GoogleAuthProvider.credential(
        idToken: idToken,
      );
      final firebaseCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      final bool user = firebaseCredential.additionalUserInfo!.isNewUser;
      if (user == true) {
        return FireBaseSuccess<bool>(true);
      } else {
        return FireBaseError<bool>("user not signed please sign up first ");
      }
    } catch (e) {
      return FireBaseError<bool>("un handeled error");
    }
  }
}
