import 'package:bloc/bloc.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/use_case/log_in_with_facebook_use_case.dart';
import 'package:fit_volt/feature/auth/log_in/domain/use_case/log_in_with_google_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'log_in_state.dart';

@injectable
class LogInCubit extends Cubit<LogInState> {
  LogInCubit(this._logInWithGoogleUseCase, this._logInWithFacebookUseCase)
    : super(LogInInitial());
  LogInWithGoogleUseCase _logInWithGoogleUseCase;
  Future<void> logInWithGoogle() async {
    final result = await _logInWithGoogleUseCase.call();
    emit(LogInWithGoogleLoading());
    switch (result) {
      case FireBaseSuccess<bool>():
        final signedUser = result.data;

        emit(LogInSuccess(signedUser));
      case FireBaseError<bool>():
        emit(LogInWithGoogleError(result.message));
    }
  }

  LogInWithFacebookUseCase _logInWithFacebookUseCase;
  Future<void> logInWithFacebook() async {
    final result = await _logInWithFacebookUseCase.call();
    emit(LogInWithFacebookLoading());
    switch (result) {
      case FireBaseSuccess<bool>():
        final signedUser = result.data;
        emit(LogInSuccess(signedUser));
      case FireBaseError<bool>():
        emit(LogInWithFacebookError(result.message));
    }
  }
}
