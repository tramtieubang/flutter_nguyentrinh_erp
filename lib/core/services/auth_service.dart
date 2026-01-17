import 'dart:convert';
import '../models/user_model.dart';
import '../network/api_client.dart';
import '../storage/local_storage.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  /// 🔐 VERIFY TOKEN
  static Future<bool> verifyToken() async {
    try {
      final token = await LocalStorage.getToken();
      if (token == null || token.isEmpty) return false;

      final response = await ApiClient.get(
        '/auth/me',
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode != 200) return false;

      final jsonData = jsonDecode(response.body);
      return jsonData['success'] == true;
    } catch (e) {
      debugPrint('verifyToken error: $e');
      return false;
    }
  }

  /// 🔑 LOGIN (NHANH – KHÔNG BLOCK)
  static Future<UserModel?> login(String username, String password) async {
    try {
      final response = await ApiClient.post(
        '/auth/login',
        body: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode != 200) return null;

      final jsonData = jsonDecode(response.body);
      if (jsonData['success'] != true) return null;

      final data = jsonData['data'];

      /// TOKEN
      final token = data['token'];
      if (token == null || token.toString().isEmpty) return null;
      await LocalStorage.saveToken(token);

      /// USER
      final userJson = data['user'];
      if (userJson == null) return null;

      final user = UserModel.fromJson(userJson);
      await LocalStorage.saveUser(user);

      return user;
    } catch (e) {
      debugPrint('login error: $e');
      return null;
    }
  }

  /// 🔓 LOGOUT
  static Future<void> logout() async {
    await LocalStorage.clearAll();
  }

  /// 🔎 CHECK LOGIN
  static Future<bool> isLoggedIn() async {
    final token = await LocalStorage.getToken();
    return token != null && token.isNotEmpty;
  }

  /// 🔁 CHANGE PASSWORD
  /// Trả về true nếu thành công, false nếu thất bại
  static Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final token = await LocalStorage.getToken();
      if (token == null || token.isEmpty) return false;

      final response = await ApiClient.post(
        '/auth/change-password',
        headers: {
          'Authorization': 'Bearer $token', // 🔹 BẮT BUỘC
        },
        body: {
          'old_password': oldPassword,
          'new_password': newPassword,
          'confirm_password': confirmPassword,
        },
      );

      if (response.statusCode != 200) return false;

      final jsonData = jsonDecode(response.body);

      // Nếu thành công trả true
      if (jsonData['success'] == true) return true;

      // Nếu thất bại, in message debug
      debugPrint('Change password failed: ${jsonData['message']}');
      return false;
    } catch (e) {
      debugPrint('changePassword exception: $e');
      return false;
    }
  }

  
}
