import 'package:dio/dio.dart';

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
}
