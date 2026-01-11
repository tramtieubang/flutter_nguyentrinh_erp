import 'dart:convert';

class NotificationModel {
  final int id;
  final String title;
  final String body;
  bool isRead; // ⚠️ KHÔNG final
  final String createdAt;
  final Map<String, dynamic> data;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
    required this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      isRead: json['is_read'] == 1,
      createdAt: json['created_at'] ?? '',
      data: json['data'] != null
          ? (json['data'] is String
              ? jsonDecode(json['data'])
              : json['data'])
          : {},
    );
  }
}

