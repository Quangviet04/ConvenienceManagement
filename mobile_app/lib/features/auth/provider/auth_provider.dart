import 'package:flutter/material.dart';
import 'package:mobile_app/features/auth/model/register_request.dart';
import 'package:mobile_app/features/auth/model/reset_password_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/login_request.dart';
import '../service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? role;

  Future<bool> login(String phone, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _authService.login(
        LoginRequest(phoneNumber: phone, password: password),
      );
      role = response.role;

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString("token", response.accessToken);

      await prefs.setString("fullName", response.fullName);

      await prefs.setString("role", response.role);

      if (response.customerId != null) {
        await prefs.setInt("customerId", response.customerId!);
      }

      if (response.staffId != null) {
        await prefs.setInt("staffId", response.staffId!);
      }

      if (response.storeId != null) {
        await prefs.setInt("storeId", response.storeId!);
      }

      return true;
    } catch (e) {
      print("LOGIN ERROR:");
      print(e);
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(
    String fullName,
    String phoneNumber,
    String password,
  ) async {
    isLoading = true;
    notifyListeners();

    bool success = await _authService.register(
      RegisterRequest(
        fullName: fullName,

        phoneNumber: phoneNumber,

        password: password,
      ),
    );

    isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> resetPassword(String phoneNumber, String newPassword) async {
    isLoading = true;
    notifyListeners();

    bool success = await _authService.resetPassword(
      ResetPasswordRequest(phoneNumber: phoneNumber, newPassword: newPassword),
    );

    isLoading = false;
    notifyListeners();

    return success;
  }
}
