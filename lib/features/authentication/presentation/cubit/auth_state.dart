import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  final bool isGoogle;

  AuthLoading({this.isGoogle = false});
}

class AuthSuccess extends AuthState {
  final User? user;

  AuthSuccess({this.user});
}

class AuthUnauthenticated extends AuthState {}

class AuthSessionCheckError extends AuthState {
  final String message;

  AuthSessionCheckError(this.message);
}

class AuthPasswordResetSuccess extends AuthState {}

class AuthLoggedOut extends AuthState {}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}
