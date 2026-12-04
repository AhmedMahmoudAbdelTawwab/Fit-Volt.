import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/entitty/user_entitty.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_with_facebook_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpWithFacebookUseCase {
  SignUpWithFacebookUseCase(this._signUpWithFacebookRepo);
  SignUpWithFacebookRepo _signUpWithFacebookRepo;
  Future<FireBaseResult<UserEntitty>> call() async =>
      await _signUpWithFacebookRepo.SignUpWithFacebook();
}
