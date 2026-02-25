// services/login_service.dart
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';

class LoginService {
  final HiveService _hiveService = HiveService();

  // ✅ Validate against local Hive users
  Future<UserModel?> login(String username, String password) async {
    try {
      final user =
          await _hiveService.validateLogin(username, password); // ✅ await
      if (user != null) {
        await _hiveService.saveCurrentUser(user);
        return user;
      }
      return null;
    } catch (e) {
      //print('LoginService error: $e');
      return null;
    }
  }

  Future<UserModel?> getCurrentUser() async {
  try {
    final user = await _hiveService.getCurrentUser();
    return user;
  } catch (e) {
      //print('LoginService error: $e');
      return null;
    }
  }

  Future<void> logout() async {
    try {
      await _hiveService.clearCurrentUser();
    } catch (e) {
      //print('Logout error: $e');
    }
  }

}
