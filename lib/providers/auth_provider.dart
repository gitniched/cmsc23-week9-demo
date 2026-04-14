import 'package:cmsc23/api/firebase_auth_api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserAuthProvider with ChangeNotifier {
  late FirebaseAuthApi authService = FirebaseAuthApi();
  late Stream<User?> _userStream;

  Stream<User?> get userStream => _userStream;

  UserAuthProvider() {
    authService = FirebaseAuthApi();
    fetchAuthentication();
  }

  void fetchAuthentication() {
    _userStream = authService.getUser();
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    await authService.signIn(email, password);
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    await authService.signUp(email, password);
    notifyListeners();
  }

  Future<void> signOut() async {
    await authService.signOut();
    notifyListeners();
  }
}
