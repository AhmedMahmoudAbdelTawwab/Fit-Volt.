part of 'log_in_cubit.dart';

@immutable
sealed class LogInState {}

final class LogInInitial extends LogInState {}

final class LogInLoading extends LogInState {}

final class LogInSuccess extends LogInState {
  LogInSuccess(this.response);
  final bool response;
}

final class LogInError extends LogInState {
  LogInError(this.errorMessage);
  final String errorMessage;
}
