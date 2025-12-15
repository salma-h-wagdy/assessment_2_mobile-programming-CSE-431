import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/utils/auth.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  final AuthService _authService = AuthService();

  Future<void> signIn(String email, String password) async {
    User? user = await _authService.signIn(email, password);
    _currentUser = user;
    notifyListeners();
  }
  Future<void> signUp(String email, String password) async {
    User? user = await _authService.signUp(email, password);
    _currentUser = user;
    notifyListeners();
  }
  Future<void> signOut() async {
    await _authService.signOut();
    notifyListeners();
  }

  User? get currentUser => _authService.getCurrentUser();
  bool get isAuthenticated => _currentUser != null;

}

// Consumer<AuthProvider>(
//   builder: (context, authProvider, _) {
//     if (authProvider.currentUser == null) {
//       return const SigninUp();
//     }
//     return const Screen();?
//   },
// )