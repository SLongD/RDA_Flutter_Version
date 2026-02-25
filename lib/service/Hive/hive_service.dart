import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/Model/leave_model.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const _userBox = 'userBox';
  static const _loggedInKey = 'current_user';

  static Box<LeaveModel>? _leaveBox;
  static Box<PermissionModel>? _permissionBox;
  static Box<OvertimeModel>? _overtimeBox;
  static Box<AttendanceModel>? _attendanceBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    _registerAdapters();
    //await _clearCorruptedBoxes(); // add this
    //await Hive.deleteBoxFromDisk(_userBox);
    await _openBoxes();
    await _seedDefaultUsers();
  }

  // static Future<void> _clearCorruptedBoxes() async {
  //   try {
  //     await Hive.deleteBoxFromDisk('leaves');
  //     await Hive.deleteBoxFromDisk('permissions');
  //     await Hive.deleteBoxFromDisk('overtimes');
  //   } catch (_) {}
  // }

  static void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter()); // typeId: 1
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(LeaveModelAdapter()); // typeId: 0
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(PermissionModelAdapter()); // typeId: 2
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(OvertimeModelAdapter()); // typeId: 3
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(AttendanceModelAdapter()); // typeId: 4
    }
  }

  static Box<AttendanceModel> get attendanceBox {
    if (_attendanceBox == null || !_attendanceBox!.isOpen) {
      throw HiveError('AttendanceBox not open. Call HiveService.init() first.');
    }
    return _attendanceBox!;
  }

  // Add this getter to HiveService
  static Box<UserModel> get userBox {
    if (!Hive.isBoxOpen(_userBox)) {
      throw HiveError('UserBox not open. Call HiveService.init() first.');
    }
    return Hive.box<UserModel>(_userBox);
  }

  static Future<void> _openBoxes() async {
    await Hive.openBox<UserModel>(_userBox);
    _leaveBox = await Hive.openBox<LeaveModel>('leaves');
    _permissionBox = await Hive.openBox<PermissionModel>('permissions');
    _overtimeBox = await Hive.openBox<OvertimeModel>('overtimes');
    _attendanceBox = await Hive.openBox<AttendanceModel>('attendances');
  }

  // ─── Box Getters ─────────────────────────────────────────────
  static Box<LeaveModel> get leaveBox {
    if (_leaveBox == null || !_leaveBox!.isOpen) {
      throw HiveError('LeaveBox not open. Call HiveService.init() first.');
    }
    return _leaveBox!;
  }

  static Box<PermissionModel> get permissionBox {
    if (_permissionBox == null || !_permissionBox!.isOpen) {
      throw HiveError('PermissionBox not open. Call HiveService.init() first.');
    }
    return _permissionBox!;
  }

  static Box<OvertimeModel> get overtimeBox {
    if (_overtimeBox == null || !_overtimeBox!.isOpen) {
      throw HiveError('OvertimeBox not open. Call HiveService.init() first.');
    }
    return _overtimeBox!;
  }

  // ─── User Methods ─────────────────────────────────────────────
  static Future<void> _seedDefaultUsers() async {
    final box = Hive.box<UserModel>(_userBox);

    await box.put(
        'Admin',
        UserModel(
          username: 'Admin',
          email: 'emily.johnson@x.dummyjson.com',
          firstName: 'Admin',
          lastName: 'User',
          image:
              'https://i.pinimg.com/736x/45/0a/4c/450a4ceed6412860cee78bebb729e7fa.jpg',
          password: '123',
          role: 'admin',
          id: '1',
        ));

    await box.put(
        'KLong',
        UserModel(
          username: 'KLong',
          email: 'michael.williams@x.dummyjson.com',
          firstName: 'Kim',
          lastName: 'Long',
          image:
              'https://i.pinimg.com/736x/b2/e0/d8/b2e0d841738b7435c45b7300c43b7811.jpg',
          password: '1234',
          role: 'student',
          id: '2',
        ));
  }

  Future<Box<UserModel>> get _box async {
    if (!Hive.isBoxOpen(_userBox)) {
      return await Hive.openBox<UserModel>(_userBox);
    }
    return Hive.box<UserModel>(_userBox);
  }

  Future<UserModel?> validateLogin(String username, String password) async {
    final box = await _box;
    final user = box.get(username);
    if (user != null && user.password == password) return user;
    return null;
  }

  Future<UserModel?> changeUserImage(String newImagePath) async {
    try {
      final currentUser = await getCurrentUser();

      if (currentUser == null) return null;

      // Update image
      currentUser.image = newImagePath;

      // Save updated user
      await saveCurrentUser(currentUser);

      return currentUser;
    } catch (e) {
      //print('Change image error: $e');
      return null;
    }
  }

  Future<void> saveCurrentUser(UserModel user) async {
    final box = await _box;
    await box.put(
        _loggedInKey,
        UserModel(
          username: user.username,
          email: user.email,
          firstName: user.firstName,
          lastName: user.lastName,
          image: user.image,
          password: user.password,
          role: user.role,
          id: user.id
        ));
  }

  Future<UserModel?> getCurrentUser() async {
    final box = await _box;
    return box.get(_loggedInKey);
  }

  Future<bool> isLoggedIn() async {
    final box = await _box;
    return box.get(_loggedInKey) != null;
  }

  Future<void> clearCurrentUser() async {
    final box = await _box;
    await box.delete(_loggedInKey);
  }
}
