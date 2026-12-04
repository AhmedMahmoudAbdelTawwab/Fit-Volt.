import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/sign_up/data/firebase/firebase_sign_up_with_facevook.dart';
import 'package:fit_volt/feature/auth/sign_up/data/model/user_dto.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/entitty/user_entitty.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/repo/data_source/sign_up_with_facebook_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpWithFacebookDataSource)
class SignUpWithFacebookDataSourceImp implements SignUpWithFacebookDataSource {
  SignUpWithFacebookDataSourceImp(this._firebaseSignUpWithFacevook);
  FirebaseSignUpWithFacevook _firebaseSignUpWithFacevook;

  @override
  Future<FireBaseResult<UserEntitty>> signUpWithFacebook() async {
    final result = await _firebaseSignUpWithFacevook.signUpWithFacebook();
    switch (result) {
      case FireBaseSuccess<UserDto>():
        return FireBaseSuccess<UserEntitty>(result.data.toEntitty());
      case FireBaseError<UserDto>():
        return FireBaseError<UserEntitty>(result.message);
    }
  }
}
