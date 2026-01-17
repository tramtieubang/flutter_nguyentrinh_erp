import 'package:flutter/material.dart';

import '../../core/models/notification_model.dart';
import '../../core/services/notification_service.dart';
import '../../core/events/notification_event.dart';
import 'notification_detail_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _loading = true;
  List<NotificationModel> _notifications = [];

  @override
  void initState() {
    super.initState();

    _loadNotifications();

    /// 👂 Lắng nghe khi có thông báo mới (FCM / badge)
    NotificationEvent.refresh.addListener(_handleRefresh);
  }

  @override
  void dispose() {
    NotificationEvent.refresh.removeListener(_handleRefresh);
    super.dispose();
  }

  /// ===============================
  /// EVENT REFRESH
  /// ===============================
  void _handleRefresh() {
    _loadNotifications();
  }

  /// ===============================
  /// LOAD DANH SÁCH THÔNG BÁO
  /// ===============================
  Future<void> _loadNotifications() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
    });

    try {
      final data = await NotificationService.fetchNotifications();
      if (!mounted) return;

      setState(() {
        _notifications = data;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  /// ===============================
  /// MỞ THÔNG BÁO + ĐÁNH DẤU ĐÃ ĐỌC
  /// ===============================
  Future<void> _openNotification(NotificationModel item) async {
    if (!item.isRead) {
      final ok = await NotificationService.markAsRead(item.id);
      if (ok && mounted) {
        setState(() {
          item.isRead = true;
        });

        /// 🔥 cập nhật badge
        NotificationEvent.notify();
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
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 5, 26, 35),
              Color.fromARGB(255, 15, 38, 46),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
                : _buildNotificationList(),
          ),
        ),
      ),
    );
  }

  /// ===============================
  /// UI DANH SÁCH THÔNG BÁO
  /// ===============================
  Widget _buildNotificationList() {
    if (_notifications.isEmpty) {
      return const Center(
        child: Text(
          'Không có thông báo',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      );
    }

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemCount: _notifications.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = _notifications[index];
        final isUnread = !item.isRead;

        return GestureDetector(
          onTap: () => _openNotification(item),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isUnread
                  ? Colors.orange.withAlpha(35)
                  : Colors.white.withAlpha(15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isUnread ? Colors.orangeAccent : Colors.white24,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: isUnread
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 6),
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
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.circle,
                      color: Colors.orangeAccent,
                      size: 10,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
