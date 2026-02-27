
import 'package:flutter_start/http/api_clinent.dart';
import 'package:flutter_start/http/api_service.dart';
import 'package:flutter_start/http/base_dio.dart';
import 'package:flutter_start/http/models/request/login_request.dart';
import 'package:flutter_start/http/models/response/login_response.dart';
import 'package:flutter_start/http/models/user_model.dart';
import 'package:flutter_start/http/services/token_manager.dart';

class UserService {
  final ApiService _apiService;   
  final ApiClient _apiClient;     

  UserService()
      : _apiService = ApiService(BaseDio.getInstance()),
        _apiClient = ApiClient();

  // ── Uses Retrofit ──────────────
  Future<LoginResponse> login({
    required String email,
    required String password,
    required String deviceId,
    required String fcmToken,
  }) async {
    try {
      final response = await _apiService.login(
        LoginRequest(
          email: email,
          password: password,
          deviceId: deviceId,
          fcmToken: fcmToken,
        ),
      );
      await TokenManager.saveToken(response.payload.accessToken);
      return response;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // ── Uses Retrofit (typed) ──────────────────────────────
  Future<UserModel> getCurrentUser() async {
    try {
      return await _apiService.getCurrentUser();
    } catch (e) {
      throw Exception('Failed to fetch user: $e');
    }
  }

  // ── Uses ApiClient (reusable, flexible) ────────────────
  Future<UserModel> getUserById(int id) async {
    return _apiClient.get(
      '/users/$id',
      fromJson: (data) => UserModel.fromJson(data),
    );
  }

  Future<UserModel> updateUser(int id, Map<String, dynamic> body) async {
    return _apiClient.patch(
      '/users/$id',
      body: body,
      fromJson: (data) => UserModel.fromJson(data),
    );
  }

  Future<void> deleteUser(int id) async {
    await _apiClient.delete('/users/$id');
  }

  Future<void> logout() async {
    await TokenManager.clearToken();
  }

  Future<UserModel> changeProfile(String? imageUrl) async {
    final response =  await _apiService.changeProfile(imageUrl?? "");
    return response;
  }
}
// ```

// ---

// ### Your Updated Architecture
// ```
// UserViewModel
//       ↓
// UserService
//    ↙        ↘
// ApiService   ApiClient        ← two tools, one job each
// (Retrofit)  (Reusable wrap)
//       ↘        ↙
//        BaseDio                ← single Dio config, interceptors, auth
//           ↓
//        Server