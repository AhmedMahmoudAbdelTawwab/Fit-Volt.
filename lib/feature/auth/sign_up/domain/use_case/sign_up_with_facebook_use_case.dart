import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/entitty/user_entitty.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_with_google_repo.dart';

class SignUpWithFacebookUseCase {
  SignUpWithFacebookUseCase(this._signUpWithGoogleRepo);
  SignUpWithGoogleRepo _signUpWithGoogleRepo;
  Future<FireBaseResult<UserEntitty>> call() async =>
      await _signUpWithGoogleRepo.signUpWithGoogle();
}
