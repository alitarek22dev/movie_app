import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/errors/auth_error_mapper.dart';

class AuthRemoteDataSource {
  final FirebaseAuth? _firebaseAuth;
  final GoogleSignIn? _googleSignIn;
  Future<void>? _googleSignInInitFuture;

  AuthRemoteDataSource({
    this._firebaseAuth,
    this._googleSignIn,
  });

  FirebaseAuth get _auth => _firebaseAuth ?? FirebaseAuth.instance;
  GoogleSignIn get _google => _googleSignIn ?? GoogleSignIn.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Ensures `GoogleSignIn.instance.initialize()` is invoked at most once.
  Future<void> _ensureGoogleSignInInitialized() async {
    final initFuture = _googleSignInInitFuture ??= _google.initialize();
    try {
      await initFuture;
    } catch (_) {
      _googleSignInInitFuture = null;
      rethrow;
    }
  }

  Future<T> _runAuthCall<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthFailure {
      rethrow;
    } on GoogleSignInException catch (e) {
      throw AuthFailure(AuthErrorMapper.fromGoogleSignInException(e));
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(AuthErrorMapper.fromFirebaseAuthException(e));
    } on FirebaseException catch (e) {
      throw AuthFailure(AuthErrorMapper.fromFirebaseException(e));
    } catch (e) {
      throw AuthFailure(AuthErrorMapper.fromError(e));
    }
  }

  Future<User?> register({
    required String name,
    required String email,
    required String password,
  }) {
    return _runAuthCall(() async {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(name);
      await credential.user?.reload();

      return _auth.currentUser ?? credential.user;
    });
  }

  Future<User?> login({
    required String email,
    required String password,
  }) {
    return _runAuthCall(() async {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return credential.user;
    });
  }

  Future<User?> loginWithGoogle() {
    return _runAuthCall(() async {
      await _ensureGoogleSignInInitialized();

      if (!_google.supportsAuthenticate()) {
        throw const AuthFailure(
          'Google Sign-In is not supported on this platform.',
        );
      }

      final googleUser = await _google.authenticate();
      final idToken = googleUser.authentication.idToken;

      if (idToken == null) {
        throw const AuthFailure(
          'Failed to retrieve Google authentication token. Please try again.',
        );
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _auth.signInWithCredential(credential);

      return userCredential.user;
    });
  }

  Future<void> sendPasswordResetEmail({
    required String email,
  }) {
    return _runAuthCall(
      () => _auth.sendPasswordResetEmail(email: email),
    );
  }

  Future<void> logout() async {
    final isGoogleUser = _auth.currentUser?.providerData.any(
          (provider) => provider.providerId == GoogleAuthProvider.PROVIDER_ID,
        ) ??
        false;

    await _runAuthCall(() => _auth.signOut());

    if (isGoogleUser || _googleSignInInitFuture != null) {
      try {
        await _ensureGoogleSignInInitialized();
        await _google.signOut();
      } catch (e) {
        // Firebase sign-out already succeeded; log Google sign-out failure
        // without treating the overall logout as failed.
        debugPrint('Google sign-out failed after Firebase sign-out: $e');
      }
    }
  }
}
