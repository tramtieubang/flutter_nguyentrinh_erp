import 'package:flutter/material.dart';
import '../../core/models/notification_model.dart';
import '../../core/services/notification_service.dart';
import 'notification_detail_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _loading = true;
  List<NotificationModel> notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  /// ===============================
  /// LOAD DANH SÁCH THÔNG BÁO
  /// ===============================
  Future<void> _loadNotifications() async {
    final data = await NotificationService.fetchNotifications();
    if (!mounted) return;

    setState(() {
      notifications = data;
      _loading = false;
    });
  }

  /// ===============================
  /// MỞ THÔNG BÁO + ĐÁNH DẤU ĐÃ ĐỌC
  /// ===============================
  Future<void> _openNotification(NotificationModel item) async {
    if (!item.isRead) {
      final ok = await NotificationService.markAsRead(item.id);
      if (ok && mounted) {
        setState(() => item.isRead = true);
      }
    }

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotificationDetailScreen(
          title: item.title,
          time: item.createdAt,
          content: item.body,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 5, 26, 35), Color.fromARGB(255, 15, 38, 46)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.orangeAccent,
                    ),
                  )
                : _notificationList(),
          ),
        ),
      ),
    );
  }

  /// ===============================
  /// UI DANH SÁCH THÔNG BÁO
  /// ===============================
  Widget _notificationList() {
    if (notifications.isEmpty) {
      return const Center(
        child: Text(
          'Không có thông báo',
          style: TextStyle(color: Colors.white70),
        ),
      );
    }

    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = notifications[index];
        final isUnread = !item.isRead;

        return GestureDetector(
          onTap: () => _openNotification(item),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isUnread
                  ? Colors.orange.withAlpha(35) // 🔥 CHƯA ĐỌC
                  : Colors.white.withAlpha(15), // ✅ ĐÃ ĐỌC
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isUnread ? Colors.orangeAccent : Colors.white24,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.notifications,
                  color: isUnread ? Colors.orangeAccent : Colors.white70,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight:
                              isUnread ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.createdAt,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isUnread)
                  const Icon(
                    Icons.circle,
                    color: Colors.orangeAccent,
                    size: 10,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
