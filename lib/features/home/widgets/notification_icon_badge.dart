import 'package:flutter/material.dart';
import '../../../core/services/notification_service.dart';

class NotificationIconBadge extends StatelessWidget {
  final Color color;
  final double size;

  const NotificationIconBadge({
    super.key,
    required this.color,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int>(
      future: NotificationService.countUnread(),
      builder: (context, snapshot) {
        final count = snapshot.data ?? 0;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(Icons.notifications_none, size: size, color: color),

            if (count > 0)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Center(
                    child: Text(
                      count > 99 ? '99+' : '$count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
