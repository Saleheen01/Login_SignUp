import 'package:firebase_auth/firebase_auth.dart';

/// Wraps all Firebase Authentication calls in one place so the UI
/// (login_page.dart / signup_page.dart) never talks to Firebase directly.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Returns the currently signed-in user, or null if no one is logged in.
  User? get currentUser => _auth.currentUser;

  /// Stream you can listen to anywhere in the app to react to auth state
  /// changes (e.g. show Home page if logged in, else show Login page).
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Signs up a new user with email & password.
  /// Throws a FirebaseAuthException on failure (handled in the UI).
  Future<User?> signUp({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return credential.user;
  }

  /// Logs in an existing user with email & password.
  Future<User?> logIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return credential.user;
  }

  /// Sends a password reset email.
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  /// Signs the current user out.
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Converts Firebase's error codes into friendly messages for the UI.
  String friendlyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address looks invalid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
        return 'No account found with that email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account already exists with that email.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'network-request-failed':
        return 'Network error. Check your connection and try again.';
      default:
        return e.message ?? 'Something went wrong. Please try again.';
    }
  }
}
