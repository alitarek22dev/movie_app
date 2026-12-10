
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/auth_error_mapper.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit({
    required this.authRepository,
  }) : super(AuthInitial());

  User? get currentUser => authRepository.currentUser;

  /// Checks Firebase Auth's persisted session using authStateChanges.
  Future<void> checkAuthStatus() async {
    try {
      if (!isClosed) {
        emit(AuthLoading());
      }

      final user = await authRepository.authStateChanges.first.timeout(
        const Duration(seconds: 5),
      );

      if (isClosed) return;

      if (user != null) {
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthUnauthenticated());
      }
    } on TimeoutException {
      if (isClosed) return;

      final cachedUser = authRepository.currentUser;

      if (cachedUser != null) {
        emit(AuthSuccess(user: cachedUser));
      } else {
        emit(
          AuthSessionCheckError(
            'Unable to verify your session. Please check your connection and try again.',
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(AuthSessionCheckError(AuthErrorMapper.fromError(e)));
      }
    }
  }

  Future<void> _runAuthAction<T>({
    required Future<T> Function() action,
    required AuthState Function(T result) onSuccess,
    bool isGoogle = false,
  }) async {
    try {
      if (!isClosed) {
        emit(AuthLoading(isGoogle: isGoogle));
      }

      final result = await action();

      if (!isClosed) {
        emit(onSuccess(result));
      }
    } catch (e) {
      if (!isClosed) {
        emit(AuthError(AuthErrorMapper.fromError(e)));
      }
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) {
    return _runAuthAction(
      action: () => authRepository.register(
        name: name,
        email: email,
        password: password,
      ),
      onSuccess: (user) => AuthSuccess(user: user),
    );
  }

  Future<void> login({
    required String email,
    required String password,
  }) {
    return _runAuthAction(
      action: () => authRepository.login(
        email: email,
        password: password,
      ),
      onSuccess: (user) => AuthSuccess(user: user),
    );
  }

  Future<void> loginWithGoogle() {
    return _runAuthAction(
      action: authRepository.loginWithGoogle,
      onSuccess: (user) => AuthSuccess(user: user),
      isGoogle: true,
    );
  }

  Future<void> sendPasswordResetEmail({
    required String email,
  }) {
    return _runAuthAction(
      action: () => authRepository.sendPasswordResetEmail(
        email: email,
      ),
      onSuccess: (_) => AuthPasswordResetSuccess(),
    );
  }

  Future<void> logout() {
    return _runAuthAction(
      action: authRepository.logout,
      onSuccess: (_) => AuthLoggedOut(),
    );
  }

  Future<void> deleteAccount() {
    return _runAuthAction(
      action: authRepository.deleteAccount,
      onSuccess: (_) => AuthLoggedOut(),
    );
  }
}
