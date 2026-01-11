import 'package:flutter/material.dart';
import 'feature_item.dart';
import 'notification_icon_badge.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 item trên 1 dòng
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      children: [
        FeatureItem(
          icon: Icons.work_outline,
          label: 'Công việc',
          iconColor: Colors.green,
        ),
         FeatureItem(
          icon: Icons.app_registration,
          label: 'Đăng ký',
          iconColor: Colors.orange,
        ),       
        FeatureItem(
          icon: Icons.bar_chart_outlined,
          label: 'Báo cáo',
          iconColor: Colors.blue,
        ),
        FeatureItem(
          customIcon: NotificationIconBadge(color: Colors.red),
          label: 'Thông báo',
          iconColor: Colors.red,
        ),
      ],
    );
  }
}
