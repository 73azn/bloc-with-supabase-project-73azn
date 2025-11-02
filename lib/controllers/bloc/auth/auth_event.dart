part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class AuthLoginEvent extends AuthEvent {
  BuildContext context;
  AuthLoginEvent(this.context);
}

class AuthSignUpEvent extends AuthEvent {
  BuildContext context;
  AuthSignUpEvent(this.context);
}
