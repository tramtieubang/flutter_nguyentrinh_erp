import 'package:flutter/material.dart';
import '../../../core/models/work_assignment_model.dart';

class WorkInfo extends StatelessWidget {
  final WorkAssignmentModel item; // ✅ ĐÚNG

  const WorkInfo({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${item.startDate} • ${item.endDate}',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
