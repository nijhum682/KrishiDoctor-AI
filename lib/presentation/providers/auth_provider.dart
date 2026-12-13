import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/user_profile_model.dart';

class AuthProvider extends ChangeNotifier {
  static const String _keyUsers = 'krishi_registered_users_v1';
  static const String _keyCurrentPhone = 'krishi_logged_in_phone_v1';

  bool _isInitialized = false;
  UserProfile? _currentUser;
  String? _lastSignedUpPhone;

  bool get isInitialized => _isInitialized;
  bool get isLoggedIn => _currentUser != null;
  UserProfile? get currentUser => _currentUser;
  String? get lastSignedUpPhone => _lastSignedUpPhone;

  AuthProvider() {
    _loadSession();
  }

  Future<void> _loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final loggedInPhone = prefs.getString(_keyCurrentPhone);
      if (loggedInPhone != null && loggedInPhone.isNotEmpty) {
        final users = await _getRegisteredUsers(prefs);
        for (final u in users) {
          if (u.phone == loggedInPhone) {
            _currentUser = u;
            break;
          }
        }
      }
    } catch (_) {}
    _isInitialized = true;
    notifyListeners();
  }

  Future<List<UserProfile>> _getRegisteredUsers(SharedPreferences prefs) async {
    final rawList = prefs.getStringList(_keyUsers) ?? [];
    return rawList
        .map((str) {
          try {
            return UserProfile.fromJson(jsonDecode(str));
          } catch (_) {
            return null;
          }
        })
        .whereType<UserProfile>()
        .toList();
  }

  Future<void> _saveRegisteredUsers(
      SharedPreferences prefs, List<UserProfile> users) async {
    final rawList = users.map((u) => jsonEncode(u.toJson())).toList();
    await prefs.setStringList(_keyUsers, rawList);
  }

  Future<String?> signUp(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getRegisteredUsers(prefs);

    final cleanPhone = profile.phone.trim();
    if (users.any((u) => u.phone == cleanPhone)) {
      return 'DUPLICATE_PHONE';
    }

    final newUser = profile.copyWith(phone: cleanPhone);
    users.add(newUser);
    await _saveRegisteredUsers(prefs, users);
    _lastSignedUpPhone = cleanPhone;
    notifyListeners();
    return null;
  }

  Future<String?> signIn(String phone, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getRegisteredUsers(prefs);
    final cleanPhone = phone.trim();

    if (users.isEmpty) {
      return 'NO_ACCOUNT';
    }

    for (final u in users) {
      if (u.phone == cleanPhone) {
        if (u.password == password) {
          _currentUser = u;
          await prefs.setString(_keyCurrentPhone, u.phone);
          notifyListeners();
          return null;
        }
        return 'WRONG_PASSWORD';
      }
    }
    return 'USER_NOT_FOUND';
  }

  Future<String?> updateProfile({
    required String fullName,
    required String phone,
    required String district,
    required String primaryCrop,
    String? newPassword,
  }) async {
    if (_currentUser == null) return 'NOT_LOGGED_IN';

    final prefs = await SharedPreferences.getInstance();
    final users = await _getRegisteredUsers(prefs);
    final oldPhone = _currentUser!.phone;
    final cleanNewPhone = phone.trim();

    if (cleanNewPhone != oldPhone &&
        users.any((u) => u.phone == cleanNewPhone)) {
      return 'DUPLICATE_PHONE';
    }

    final updated = _currentUser!.copyWith(
      fullName: fullName.trim(),
      phone: cleanNewPhone,
      district: district,
      primaryCrop: primaryCrop,
      password: (newPassword != null && newPassword.trim().isNotEmpty)
          ? newPassword.trim()
          : _currentUser!.password,
    );

    final idx = users.indexWhere((u) => u.phone == oldPhone);
    if (idx != -1) {
      users[idx] = updated;
    } else {
      users.add(updated);
    }

    await _saveRegisteredUsers(prefs, users);
    await prefs.setString(_keyCurrentPhone, updated.phone);
    _currentUser = updated;
    notifyListeners();
    return null;
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCurrentPhone);
    _currentUser = null;
    notifyListeners();
  }
}
