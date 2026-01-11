import 'dart:convert';

import '../models/notification_model.dart';
import '../network/api_client.dart';

class NotificationService {
  NotificationService._(); // không cho new

  /// ===============================
  /// 🔹 Parse JSON an toàn
  /// ===============================
  static Map<String, dynamic>? _safeJson(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  /// ===============================
  /// 📌 Lấy danh sách thông báo
  /// GET /notification/list
  /// ===============================
  static Future<List<NotificationModel>> fetchNotifications() async {
    try {
      final res = await ApiClient.get('/notification/list');

      if (res.statusCode != 200) return [];

      final json = _safeJson(res.body);
      if (json == null || json['success'] != true) return [];

      final data = json['data'];
      if (data is! List) return [];

      return data
          .whereType<Map<String, dynamic>>()
          .map((e) => NotificationModel.fromJson(e))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// ==================================
  /// 📌 Đánh dấu 1 thông báo đã đọc
  /// POST /notification/read?id=ID
  /// ==================================
  static Future<bool> markAsRead(int id) async {
    try {
      final res = await ApiClient.post('/notification/read?id=$id');

      if (res.statusCode != 200) return false;

      final json = _safeJson(res.body);
      return json?['success'] == true;
    } catch (_) {
      return false;
    }
  }

  /// ==================================
  /// 📌 Đánh dấu TẤT CẢ đã đọc
  /// POST /notification/read-all
  /// ==================================
  static Future<bool> markAllAsRead() async {
    try {
      final res = await ApiClient.post('/notification/read-all');

      if (res.statusCode != 200) return false;

      final json = _safeJson(res.body);
      return json?['success'] == true;
    } catch (_) {
      return false;
    }
  }

  /// ==================================
  /// 📌 Đếm số thông báo CHƯA ĐỌC
  /// GET /notification/unread-count
  /// ==================================
  static Future<int> countUnread() async {
    try {
      final res = await ApiClient.get('/notification/unread-count');

      if (res.statusCode != 200) return 0;

      final json = _safeJson(res.body);
      if (json == null || json['success'] != true) return 0;

      final data = json['data'];

      if (data is int) return data;
      if (data is String) return int.tryParse(data) ?? 0;

      return 0;
    } catch (_) {
      return 0;
    }
  }
}
