import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  User? get currentUser;

  Future<User?> register({
    required String name,
    required String email,
    required String password,
  });

  Future<User?> login({
    required String email,
    required String password,
  });

  Future<User?> loginWithGoogle();

  Future<void> sendPasswordResetEmail({
    required String email,
  });

  Future<void> logout();
}
