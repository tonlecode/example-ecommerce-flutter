import 'package:flutter/foundation.dart';

import '../../../data/models/app_user.dart';

/// Which sign-in is currently in progress (drives per-button spinners).
enum AuthMethod { none, facebook, google }

/// Holds the auth session for the app.
///
/// This demo simulates the sign-in flow for both providers. To wire up *real*
/// logins:
///   • Facebook → add `flutter_facebook_auth` (+ Firebase) and swap the body of
///     [signInWithFacebook] for `FacebookAuth.instance.login()`.
///   • Google   → add `google_sign_in` (+ Firebase) and swap the body of
///     [signInWithGoogle] for `GoogleSignIn().signIn()`.
/// Both then exchange their token for a Firebase credential via
/// `FirebaseAuth.instance.signInWithCredential(...)`.
class AuthProvider extends ChangeNotifier {
  AppUser? _user;
  AuthMethod _pending = AuthMethod.none;

  AppUser? get user => _user;
  AuthMethod get pending => _pending;
  bool get isLoading => _pending != AuthMethod.none;
  bool get isLoggedIn => _user != null;

  /// Simulated Facebook login.
  Future<void> signInWithFacebook() => _simulateSignIn(
        AuthMethod.facebook,
        const AppUser(
          name: 'Alex Demo',
          email: 'alex.demo@facebook.com',
          photoUrl:
              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&q=80',
        ),
      );

  /// Simulated Google login.
  Future<void> signInWithGoogle() => _simulateSignIn(
        AuthMethod.google,
        const AppUser(
          name: 'Alex Demo',
          email: 'alex.demo@gmail.com',
          photoUrl:
              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&q=80',
        ),
      );

  /// Shared fake-network sign-in used by both providers.
  Future<void> _simulateSignIn(AuthMethod method, AppUser user) async {
    if (isLoading) return;
    _pending = method;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 1200));

    _user = user;
    _pending = AuthMethod.none;
    notifyListeners();
  }

  void signOut() {
    _user = null;
    notifyListeners();
  }
}
