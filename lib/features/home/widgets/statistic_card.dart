// lib/core/ui/statistic_card.dart
import 'package:flutter/material.dart';
import '../../../core/models/work_status_model.dart';

class StatisticCard extends StatelessWidget {
  final List<WorkStatus> statuses;

  const StatisticCard({super.key, required this.statuses});

  @override
  Widget build(BuildContext context) {
    final double cardWidth = 104; // width cố định mỗi card
    final double cardHeight = 180; // chiều cao cố định

    return SizedBox(
      height: cardHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 0),
        itemCount: statuses.length,
        itemBuilder: (context, index) {
          final status = statuses[index];
          final color = Color(int.parse('0xff${status.color.substring(1)}'));

          // Icon theo trạng thái
          IconData iconData;
          switch (status.name) {
            case 'Hoàn thành':
              iconData = Icons.check_circle_outline;
              break;
            case 'Chưa hoàn thành':
              iconData = Icons.work_outline;
              break;
            case 'Trễ hạn':
              iconData = Icons.notifications_none;
              break;
            case 'Đang thực hiện':
              iconData = Icons.play_arrow;
              break;
            case 'Tạm dừng':
              iconData = Icons.pause_circle_outline;
              break;
            case 'Bị hủy':
              iconData = Icons.cancel_outlined;
              break;
            default:
              iconData = Icons.work_outline;
          }

          return Container(
            width: cardWidth,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [color.withAlpha((0.7 * 255).round()), color.withAlpha((0.4 * 255).round())],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withAlpha((0.3 * 255).round()),
                  blurRadius: 4,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Icon(iconData, color: Colors.white, size: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  '${status.count}',
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  status.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
