import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_facebook_data_source.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_facebook_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithFacebookRepo)
class LogInWithFacebookRepoImp implements LogInWithFacebookRepo {
  LogInWithFacebookRepoImp(this._logInWithFacebookDataSource);
  LogInWithFacebookDataSource _logInWithFacebookDataSource;
  @override
  Future<FireBaseResult<bool>> logInWithFacebool() async {
    final result = await _logInWithFacebookDataSource.logInWithFacebool();
    return result;
  }
}
