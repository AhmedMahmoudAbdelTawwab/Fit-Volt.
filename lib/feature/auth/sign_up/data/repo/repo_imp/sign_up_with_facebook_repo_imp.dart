import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/entitty/user_entitty.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/repo/data_source/sign_up_with_facebook_data_source.dart';
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_with_facebook_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpWithFacebookRepo)
class SignUpWithFacebookRepoImp implements SignUpWithFacebookRepo {
  SignUpWithFacebookRepoImp(this._signUpWithFacebookDataSource);
  SignUpWithFacebookDataSource _signUpWithFacebookDataSource;

  @override
  Future<FireBaseResult<UserEntitty>> SignUpWithFacebook() async {
    final result = await _signUpWithFacebookDataSource.signUpWithFacebook();
    return result;
  }
}
