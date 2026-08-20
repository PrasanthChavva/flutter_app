import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession({
    required UserModel user,
    required String accessToken,
    required String refreshToken,
  });

  Future<UserModel?> getSavedUser();

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const String _userKey = 'user_data';

  static const String _accessTokenKey = 'access_token';

  static const String _refreshTokenKey = 'refresh_token';

  @override
  Future<void> saveSession({
    required UserModel user,
    required String accessToken,
    required String refreshToken,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString(_userKey, jsonEncode(user.toJson()));

    await prefs.setString(_accessTokenKey, accessToken);

    await prefs.setString(_refreshTokenKey, refreshToken);
  }

  @override
  Future<UserModel?> getSavedUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? userJson = prefs.getString(_userKey);

    if (userJson == null) {
      return null;
    }

    try {
      final Map<String, dynamic> json = Map<String, dynamic>.from(
        jsonDecode(userJson) as Map,
      );

      return UserModel.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String?> getAccessToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(_accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(_refreshTokenKey);
  }

  @override
  Future<void> clearSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.remove(_userKey);

    await prefs.remove(_accessTokenKey);

    await prefs.remove(_refreshTokenKey);
  }
}
