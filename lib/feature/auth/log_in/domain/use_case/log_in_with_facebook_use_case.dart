import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_facebook_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogInWithFacebookUseCase {
  LogInWithFacebookUseCase(this._logInWithFacebookRepo);
  LogInWithFacebookRepo _logInWithFacebookRepo;
  Future<FireBaseResult<bool>> call() async =>
      await _logInWithFacebookRepo.logInWithFacebool();
}
