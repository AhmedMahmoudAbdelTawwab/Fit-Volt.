import 'package:fit_volt/core/network/fire_base_result.dart';

abstract interface class LogInWithGoogleDataSource {
  Future<FireBaseResult<bool>> logInWithGoogle();
}
