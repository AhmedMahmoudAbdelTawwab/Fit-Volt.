part of 'log_in_cubit.dart';

@immutable
sealed class LogInState {}

final class LogInInitial extends LogInState {}

final class LogInWithGoogleLoading extends LogInState {}

final class LogInWithFacebookLoading extends LogInState {}

final class LogInSuccess extends LogInState {
  LogInSuccess(this.response);
  final bool response;
}

final class LogInWithGoogleError extends LogInState {
  LogInWithGoogleError(this.errorMessage);
  final String errorMessage;
}

final class LogInWithFacebookError extends LogInState {
  LogInWithFacebookError(this.errorMessage);
  final String errorMessage;
}
