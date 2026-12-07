import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Domain-friendly authentication exception carrying a user-facing message.
class AuthFailure implements Exception {
  final String message;

  const AuthFailure(this.message);

  @override
  String toString() => message;
}

/// Maps Firebase and Google Sign-In exceptions to clear user-facing messages.
class AuthErrorMapper {
  AuthErrorMapper._();

  static String fromError(Object error) {
    if (error is AuthFailure) {
      return error.message;
    }
    if (error is GoogleSignInException) {
      return fromGoogleSignInException(error);
    }
    if (error is FirebaseAuthException) {
      return fromFirebaseAuthException(error);
    }
    if (error is FirebaseException) {
      return fromFirebaseException(error);
    }
    return 'Something went wrong. Please try again.';
  }

  static String fromFirebaseAuthException(FirebaseAuthException exception) {
    switch (exception.code.toLowerCase()) {
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
      case 'invalid-login-credentials':
      case 'invalid_login_credentials':
        return 'Invalid email or password. Please check your credentials and try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'operation-not-allowed':
        return 'This sign-in method is currently disabled. Please contact support.';
      case 'weak-password':
        return 'Your password is too weak. Please choose a stronger password.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'network-request-failed':
        return 'No internet connection. Please check your network and try again.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method.';
      case 'requires-recent-login':
        return 'Please log in again before performing this action.';
      case 'expired-action-code':
      case 'invalid-action-code':
        return 'This verification link is invalid or has expired.';
      case 'missing-email':
        return 'Please enter your email address.';
      case 'channel-error':
        return 'Please fill in all required fields and try again.';
      case 'user-cancelled':
      case 'popup-closed-by-user':
      case 'cancelled-popup-request':
        return 'Sign-in was cancelled.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }

  static String fromGoogleSignInException(GoogleSignInException exception) {
    switch (exception.code) {
      case GoogleSignInExceptionCode.canceled:
        return 'Google sign-in was cancelled.';
      case GoogleSignInExceptionCode.interrupted:
        return 'Google sign-in was interrupted. Please try again.';
      case GoogleSignInExceptionCode.clientConfigurationError:
        return 'Google Sign-In is not configured properly for this app.';
      case GoogleSignInExceptionCode.providerConfigurationError:
        return 'Google Sign-In service is unavailable or misconfigured on this device.';
      case GoogleSignInExceptionCode.uiUnavailable:
        return 'Unable to display Google Sign-In right now. Please try again.';
      case GoogleSignInExceptionCode.userMismatch:
        return 'The selected Google account does not match your current session.';
      case GoogleSignInExceptionCode.unknownError:
        return 'Google sign-in failed. Please try again.';
    }
  }

  static String fromFirebaseException(FirebaseException exception) {
    switch (exception.code.toLowerCase()) {
      case 'network-request-failed':
      case 'unavailable':
        return 'Network error. Please check your connection and try again.';
      default:
        return 'Authentication service error. Please try again.';
    }
  }
}
