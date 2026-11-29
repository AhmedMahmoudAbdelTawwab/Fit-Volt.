import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_google_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithGoogleDataSource)
class LogInWithGoogleDataSourceImp implements LogInWithGoogleDataSource {
  @override
  Future<FireBaseResult<bool>> logInWithGoogle() {
    // TODO: implement logInWithGoogle
    throw UnimplementedError();
  }
}
