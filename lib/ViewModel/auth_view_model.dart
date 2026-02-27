
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/http/services/user_service.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';

class AuthViewmodel extends ChangeNotifier {
  final HiveService _service = HiveService();

  final userService = UserService();

  UserModel? currentUser;

  
  bool isLoading = false;

  AuthViewmodel() {
    loadCurrentUser();
  }

  Future<void> loadCurrentUser() async {
    isLoading = true;
    notifyListeners();

    currentUser = await _service.getCurrentUser();

    isLoading = false;
    notifyListeners();
  }

  Future<void> clearCurrentUser() async {
    await _service.clearCurrentUser();
    currentUser = null;
    notifyListeners();
  }

  Future<void> updateProfileImage(String path) async {
    final updatedUser = await _service.changeUserImage(path);

    if (updatedUser != null) {
      currentUser = updatedUser;
      notifyListeners();
    }
  }
}