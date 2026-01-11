import 'package:flutter/material.dart';
import '../../../core/models/work_assignment_model.dart';
import '../work_detail_screen.dart';
import 'work_icon.dart';
import 'work_info.dart';

class WorkItemCard extends StatelessWidget {
  final WorkAssignmentModel item; // ✅ ĐÚNG

  const WorkItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WorkDetailScreen(
              title: item.title,
              startDate: item.startDate,
              endDate: item.endDate,  
              description: item.description,            
            ),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blueGrey.shade900.withAlpha(40),
              Colors.blueGrey.shade700.withAlpha(20),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withAlpha(38)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const WorkIcon(),
            const SizedBox(width: 16),
            WorkInfo(item: item),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.white70, size: 16),
          ],
        ),
      ),
    );
  }
}
