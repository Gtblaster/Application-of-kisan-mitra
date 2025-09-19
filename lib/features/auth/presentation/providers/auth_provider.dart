import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:kisanmitra/features/auth/domain/usecases/get_user.dart';
import 'package:kisanmitra/features/auth/domain/usecases/sign_in.dart';
import 'package:kisanmitra/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:kisanmitra/features/auth/domain/usecases/sign_out.dart';

enum AuthState { initial, loading, authenticated, unauthenticated, error }

class AuthProvider with ChangeNotifier {
  final GetUser getUser;
  final SignIn signIn;
  final SignOut signOut;
  final SignInWithGoogle signInWithGoogle;

  AuthState _state = AuthState.initial;
  User? _user;
  String? _errorMessage;

  AuthProvider({
    required this.getUser,
    required this.signIn,
    required this.signOut,
    required this.signInWithGoogle,
  }) {
    _checkCurrentUser();
  }

  AuthState get state => _state;
  User? get user => _user;
  String? get errorMessage => _errorMessage;

  Future<void> _checkCurrentUser() async {
    _state = AuthState.loading;
    notifyListeners();
    try {
      _user = await getUser();
      _state = _user != null ? AuthState.authenticated : AuthState.unauthenticated;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> signInWithEmail(String email, String password) async {
    _state = AuthState.loading;
    notifyListeners();
    try {
      final userCredential = await signIn(email, password);
      _user = userCredential.user;
      _state = AuthState.authenticated;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> signInWithGoogleAccount() async {
    _state = AuthState.loading;
    notifyListeners();
    try {
      final userCredential = await signInWithGoogle();
      _user = userCredential.user;
      _state = AuthState.authenticated;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> signOutUser() async {
    _state = AuthState.loading;
    notifyListeners();
    try {
      await signOut();
      _user = null;
      _state = AuthState.unauthenticated;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }
}
