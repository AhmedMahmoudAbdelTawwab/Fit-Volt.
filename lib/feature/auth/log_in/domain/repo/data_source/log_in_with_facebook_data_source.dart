import 'package:fit_volt/core/network/fire_base_result.dart';

abstract interface class LogInWithFacebookDataSource {
  Future<FireBaseResult<bool>> logInWithFacebool();
}
