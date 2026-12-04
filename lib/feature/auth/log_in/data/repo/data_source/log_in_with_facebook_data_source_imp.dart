import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/data/firebase/firebase_log_in_with_facebook.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_facebook_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithFacebookDataSource)
class LogInWithFacebookDataSourceImp implements LogInWithFacebookDataSource {
  LogInWithFacebookDataSourceImp(this._firebaseLogInWithFacebook);
  FirebaseLogInWithFacebook _firebaseLogInWithFacebook;
  @override
  Future<FireBaseResult<bool>> logInWithFacebool() async {
    final result = await _firebaseLogInWithFacebook.logInWithFacebool();
    switch (result) {
      case FireBaseSuccess<bool>():
        return FireBaseSuccess<bool>(result.data);
      case FireBaseError<bool>():
        return FireBaseError<bool>(result.message);
    }
  }
}
