part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

class AuthEmptyFieldState extends AuthState {}

class AuthErrorState extends AuthState {}
