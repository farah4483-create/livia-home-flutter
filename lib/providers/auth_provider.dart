
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static Future<void>? _googleInitialization;

  late final StreamSubscription<User?> _subscription;

  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  AuthProvider() {
    _user = _auth.currentUser;

    _subscription = _auth.userChanges().listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> loginWithEmail(
      String email,
      String password,
      ) async {
    _setLoading(true);

    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      _user = result.user;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createAccount(
      String name,
      String email,
      String password,
      ) async {
    _setLoading(true);

    try {
      final result =
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      await result.user?.updateDisplayName(name.trim());

      _user = _auth.currentUser;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithGoogle() async {
    _setLoading(true);

    try {
      if (kIsWeb) {
        final result = await _auth.signInWithPopup(
          GoogleAuthProvider(),
        );

        _user = result.user;
      } else {
        final googleSignIn = GoogleSignIn.instance;

        _googleInitialization ??=
            googleSignIn.initialize();

        await _googleInitialization;

        final googleUser =
        await googleSignIn.authenticate();

        final googleAuth = googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        final result = await _auth.signInWithCredential(
          credential,
        );

        _user = result.user;
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);

    try {
      final isGoogleUser = _auth.currentUser?.providerData.any(
            (provider) => provider.providerId == 'google.com',
      ) ?? false;

      if (!kIsWeb && isGoogleUser) {
        _googleInitialization ??=
            GoogleSignIn.instance.initialize();

        await _googleInitialization;

        await GoogleSignIn.instance.signOut();
      }

      await _auth.signOut();

      _user = null;
    } finally {
      _setLoading(false);
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
