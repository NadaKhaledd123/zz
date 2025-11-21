import 'package:e_commerce_sewedy/models/user_model.dart';
import 'package:e_commerce_sewedy/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? user;

  Future<void> login({required String email, required String password}) async {
    user = await AuthService.login(email: email, password: password);
    notifyListeners();
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String contact,
  }) async {
    user = await AuthService.signUp(
      name: name,
      email: email,
      password: password,
      contact: contact,
    );
    notifyListeners();
  }
}
