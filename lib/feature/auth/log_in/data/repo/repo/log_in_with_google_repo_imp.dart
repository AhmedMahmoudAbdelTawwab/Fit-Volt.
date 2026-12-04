import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_google_data_source.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_google_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithGoogleRepo)
class LogInWithGoogleRepoImp implements LogInWithGoogleRepo {
  final LogInWithGoogleDataSource _logInWithGoogleDataSource;

  LogInWithGoogleRepoImp({required this._logInWithGoogleDataSource});
  @override
  Future<FireBaseResult<bool>> logInWithGoogle() async {
    final result = await _logInWithGoogleDataSource.logInWithGoogle();
    return result;
  }
}
