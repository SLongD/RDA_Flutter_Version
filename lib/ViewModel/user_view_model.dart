import 'package:flutter/material.dart';
import 'package:flutter_start/http/models/user_model.dart';
import 'package:flutter_start/http/services/user_service.dart';

enum ViewState { idle, loading, success, error }

class UserViewModel extends ChangeNotifier {
  final UserService _userService;

  UserViewModel({UserService? userService})
      : _userService = userService ?? UserService();

  ViewState _state = ViewState.idle;
  UserModel? _currentUser;
  Payload? _currentUserPayload;
  String? _errorMessage;
  bool _isLoggedIn = false;
  String? _role;

  ViewState get state => _state;
  UserModel? get currentUser => _currentUser;
  Payload? get currentUserPayload => _currentUserPayload;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;
  bool get isLoggedIn => _isLoggedIn;
  String? get role => _role;

  Future<void> login({
    required String email,
    required String password,
    required String deviceId,
    required String fcmToken,
  }) async {
    _setState(ViewState.loading);
    try {
      final response = await _userService.login(
        email: email,
        password: password,
        deviceId: deviceId,
        fcmToken: fcmToken,
      );
      _isLoggedIn = true;
      _role = response.payload.role;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  Future<void> getCurrentUser() async {
    _setState(ViewState.loading);
    try {
      _currentUser = await _userService.getCurrentUser();
      _currentUserPayload = _currentUser?.payload;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await _userService.logout();
    _isLoggedIn = false;
    _role = null;
    _currentUser = null;
    _setState(ViewState.idle);
  }

  Future<void> changeProfile(String? imageUrl) async{
    _setState(ViewState.loading);
    try {
      _currentUser =  await _userService.changeProfile(imageUrl);
      _isLoggedIn = true;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
    notifyListeners();
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }
}