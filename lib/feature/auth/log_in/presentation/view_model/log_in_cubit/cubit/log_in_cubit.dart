import 'package:bloc/bloc.dart';
import 'package:fit_volt/core/network/fire_base_result.dart';
import 'package:fit_volt/feature/auth/log_in/domain/use_case/log_in_with_google_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'log_in_state.dart';

@injectable
class LogInCubit extends Cubit<LogInState> {
  LogInCubit(this._logInWithGoogleUseCase) : super(LogInInitial());
  final LogInWithGoogleUseCase _logInWithGoogleUseCase;
  Future<void> logInWithGoogle() async {
    final result = await _logInWithGoogleUseCase.call();
    emit(LogInLoading());
    switch (result) {
      case FireBaseSuccess<bool>():
        final signedUser = result.data;

        emit(LogInSuccess(signedUser));
      case FireBaseError<bool>():
        emit(LogInError(result.message));
    }
  }
}
