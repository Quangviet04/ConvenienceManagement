import 'package:dio/dio.dart';
import 'package:mobile_app/features/auth/model/register_request.dart';
import '../model/reset_password_request.dart';

import '../../../core/network/api_client.dart';
import '../model/auth_response.dart';
import '../model/login_request.dart';

class AuthService {
  Future<AuthResponse> login(LoginRequest request) async {
    Response response = await ApiClient.dio.post(
      "/auth/login",
      data: request.toJson(),
    );

    return AuthResponse.fromJson(response.data);
  }

  Future<bool> register(RegisterRequest request) async {
    try {
      await ApiClient.dio.post("/auth/register", data: request.toJson());

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> resetPassword(ResetPasswordRequest request) async {
    try {
      await ApiClient.dio.put("/auth/reset-password", data: request.toJson());

      return true;
    } catch (e) {
      return false;
    }
  }
}
