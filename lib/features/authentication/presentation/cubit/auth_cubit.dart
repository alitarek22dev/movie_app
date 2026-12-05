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
}
