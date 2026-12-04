import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_volt/core/constant/on_exception_method.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/sign_up/data/model/user_dto.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseSignUpWithFacevook {
  Future<FireBaseResult<UserDto>> signUpWithFacebook() async {
    final FacebookAuth _facebookInstance = FacebookAuth.instance;
    final FirebaseAuth _firebaseAuthInstance = FirebaseAuth.instance;
    final FirebaseFirestore _fireStoreInstance = FirebaseFirestore.instance;
    try {
      final LoginResult loginResult = await _facebookInstance.login();
      if (loginResult.status == LoginStatus.success) {
        final AccessToken? accessToken = loginResult.accessToken;
        if (accessToken == null) {
          return FireBaseError<UserDto>("error in access token");
        } else {
          final OAuthCredential facebookCredrntial =
              FacebookAuthProvider.credential(accessToken.tokenString);
          final credential = await _firebaseAuthInstance.signInWithCredential(
            facebookCredrntial,
          );
          final CollectionReference<UserDto> addUser = await _fireStoreInstance
              .collection("users")
              .withConverter<UserDto>(
                fromFirestore: (snapshot, _) =>
                    UserDto.fromJson(snapshot.data()!),
                toFirestore: (json, _) => json.toJson(),
              );
          final String userId = credential.user!.uid;
          UserDto user;
          final docRef = await addUser.doc(userId);
          final snapshot = await docRef.get();
          if (snapshot.exists && snapshot.data() != null) {
            user = await snapshot.data()!;
          } else {
            user = UserDto(
              id: credential.user!.uid,
              email: credential.user!.email,
              name: credential.user!.displayName,
            );
            await docRef.set(user);
          }
          return FireBaseSuccess<UserDto>(user);
        }
      } else {
        return FireBaseError<UserDto>("error in login with facebook");
      }
    } catch (e) {
      String message = FirebaseErrorHandler.getMessage(e);
      return FireBaseError<UserDto>(message);
    }
  }
}
