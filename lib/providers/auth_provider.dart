import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/local_storage.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  final AuthService _authService = AuthService();
  final LocalStorage _localStorage = LocalStorage();

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<bool> login(String email, String password) async {
    final result = await _authService.login(email, password);
    if (result != null) {
      _user = result;
      if (result.token != null) {
        await _localStorage.saveToken(result.token!);
      }
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _user = null;
    await _localStorage.clear();
    notifyListeners();
  }
}
