import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_google_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogInWithGoogleUseCase {
  LogInWithGoogleUseCase(this._logInWithGoogleRepo);
  LogInWithGoogleRepo _logInWithGoogleRepo;
  Future<FireBaseResult<bool>> call(ArgumentError) =>
      _logInWithGoogleRepo.logInWithGoogle();
}
