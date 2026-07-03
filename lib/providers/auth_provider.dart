import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  UserModel? _user;

  UserModel? get user => _user;

  bool get isLogged => _user != null;

  Future<bool> login(
      String matricola,
      String password,
      ) async {
    _user = await _service.login(
      matricola: matricola,
      password: password,
    );

    notifyListeners();

    return _user != null;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}