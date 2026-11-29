import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';

class FirebaseErrorHandler {
  static String getMessage(Object error) {
    if (error is FirebaseAuthException) {
      return _auth(error.code);
    }

    if (error is FirebaseException && error.plugin == 'cloud_firestore') {
      return _firestore(error.code);
    }

    if (error is PlatformException) {
      return _googleSignIn(error.code);
    }

    return 'Something went wrong. Please try again.';
  }

  static String _auth(String code) {
    switch (code) {
      case 'invalid-verification-code':
        return 'The verification code is incorrect.';
      case 'invalid-verification-id':
        return 'The verification session is invalid. Request a new code.';
      case 'session-expired':
        return 'The code has expired. Request a new one.';
      case 'quota-exceeded':
        return 'Too many requests. Please try again later.';
      case 'provider-already-linked':
        return 'This account is already linked to that provider.';
      case 'no-such-provider':
        return 'This sign-in method is not linked to your account.';
      case 'user-mismatch':
        return 'The credentials do not match the signed-in user.';
      case 'invalid-phone-number':
        return 'The phone number is not valid.';
      case 'missing-email':
        return 'Please enter your email.';
      case 'internal-error':
        return 'Server error. Please try again later.';
      case 'app-not-authorized':
      case 'invalid-api-key':
        return 'The app is not configured correctly.';
      case 'web-context-cancelled':
        return 'Sign-in was cancelled.';
      case 'channel-error':
        return 'Please fill in all fields.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'account-exists-with-different-credential':
        return 'This email is registered with a different sign-in method. Try signing in with that instead.';
      case 'credential-already-in-use':
        return 'This account is already linked to another user.';
      case 'requires-recent-login':
        return 'Please sign in again to complete this action.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'network-request-failed':
        return 'No internet connection.';
      case 'expired-action-code':
      case 'invalid-action-code':
        return 'This link is invalid or has expired.';
      case 'user-token-expired':
      case 'invalid-user-token':
        return 'Your session has expired. Please sign in again.';
      case 'popup-closed-by-user':
      case 'cancelled-popup-request':
        return 'Sign-in was cancelled.';
      default:
        return 'Sign-in failed. Please try again.';
    }
  }

  static String _firestore(String code) {
    switch (code) {
      case 'permission-denied':
        return 'You don\'t have permission to do this.';
      case 'not-found':
        return 'The requested data was not found.';
      case 'already-exists':
        return 'This data already exists.';
      case 'unavailable':
        return 'Service is unavailable right now. Check your internet connection.';
      case 'deadline-exceeded':
        return 'The request took too long. Please try again.';
      case 'cancelled':
        return 'The operation was cancelled.';
      case 'unauthenticated':
        return 'Please sign in first.';
      case 'resource-exhausted':
        return 'Usage limit exceeded. Please try again later.';
      case 'failed-precondition':
        return 'This action can\'t be done right now.';
      case 'aborted':
        return 'The operation failed due to a conflict. Please try again.';
      case 'data-loss':
        return 'Some data was lost or corrupted.';
      case 'invalid-argument':
        return 'The data provided is not valid.';
      case 'internal':
      case 'unknown':
        return 'Server error. Please try again later.';
      default:
        return 'Failed to load data. Please try again.';
    }
  }

  static String _googleSignIn(String code) {
    switch (code) {
      case 'sign_in_canceled':
        return 'Sign-in was cancelled.';
      case 'network_error':
        return 'No internet connection.';
      case 'sign_in_failed':
        return 'Google sign-in failed. Please try again.';
      case 'sign_in_required':
        return 'Please sign in with your Google account.';
      case 'popup_closed':
        return 'The sign-in window was closed.';
      default:
        return 'Google sign-in error. Please try again.';
    }
  }
}
