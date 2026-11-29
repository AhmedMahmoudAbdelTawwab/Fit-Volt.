import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_google_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithGoogleRepo)
class LogInWithGoogleRepoImp implements LogInWithGoogleRepo {
  @override
  Future<FireBaseResult<bool>> logInWithGoogle() {
    // TODO: implement logInWithGoogle
    throw UnimplementedError();
  }
}
