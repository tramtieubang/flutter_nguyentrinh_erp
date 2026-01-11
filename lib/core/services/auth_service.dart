import 'dart:convert';
import '../models/user_model.dart';
import '../network/api_client.dart';
import '../storage/local_storage.dart';
import '../services/profile_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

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
      return false;
    }
  }

  /// LOGIN
  static Future<UserModel?> login(
    String username,
    String password,
  ) async {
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

      // ================= TOKEN =================
      final token = data['token'] as String?;
      if (token == null || token.isEmpty) return null;
      await LocalStorage.saveToken(token);

      // 🔔 ================= FCM TOKEN =================
      try {
        //final fcmToken = token;
        final fcmToken = await FirebaseMessaging.instance.getToken();
        if (fcmToken != null && fcmToken.isNotEmpty) {
          await ApiClient.post(
            '/staff/update-fcm-token',
            body: {'fcm_token': fcmToken},
          );
        }

      } catch (_) {
        // Không làm crash login
      }

      // ================= USER =================
      final userJson = data['user'];
      if (userJson == null) return null;

      final user = UserModel.fromJson(userJson);
      await LocalStorage.saveUser(user);

      // ================= PROFILE =================
      final profile = await ProfileService.getProfile();
      if (profile != null) {
        await LocalStorage.saveProfile(profile);
      }

      return user;
    } catch (e) {
      //print('Login error: $e');
      return null;
    }
  }

  /// LOGOUT
  static Future<void> logout() async {
    await LocalStorage.clearAll();
  }

  /// CHECK LOGIN
  static Future<bool> isLoggedIn() async {
    final token = await LocalStorage.getToken();
    return token != null && token.isNotEmpty;
  }

  /// ================= CHANGE PASSWORD =================
  /// Trả về true nếu đổi thành công, false nếu thất bại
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
        /* headers: {
          'Authorization': 'Bearer $token',
        }, */
        body: {
          'old_password': oldPassword,
          'new_password': newPassword,
          'confirm_password': confirmPassword,
        },
      );

      if (response.statusCode != 200) return false;

      final jsonData = jsonDecode(response.body);
      return jsonData['success'] == true;
    } catch (e) {
      //print('Change password error: $e');
      return false;
    }
  }



}
