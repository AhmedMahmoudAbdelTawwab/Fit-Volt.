import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/data/firebase/firebase_log_in_with_google.dart';
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_google_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogInWithGoogleDataSource)
class LogInWithGoogleDataSourceImp implements LogInWithGoogleDataSource {
  final FirebaseLogInWithGoogle _firebaseLogInWithGoogle;

  LogInWithGoogleDataSourceImp({required this._firebaseLogInWithGoogle});
  @override
  Future<FireBaseResult<bool>> logInWithGoogle() async {
    final result = await _firebaseLogInWithGoogle.logInWithGoogle();
    switch (result) {
      case FireBaseSuccess<bool>():
        return FireBaseSuccess<bool>(result.data);
      case FireBaseError<bool>():
        return FireBaseError<bool>(result.message);
    }
  }
}
