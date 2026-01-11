import 'package:flutter/material.dart';
import '../../core/models/work_assignment_model.dart';
import '../../core/services/work_assignment_service.dart';
import 'widgets/work_item_card.dart';

class WorkScreen extends StatefulWidget {
  const WorkScreen({super.key});

  @override
  State<WorkScreen> createState() => _WorkScreenState();
}

class _WorkScreenState extends State<WorkScreen>
    with AutomaticKeepAliveClientMixin {

  bool _loading = true;
  bool _loaded = false;

    final List<WorkAssignmentModel> works = [];

  @override
  bool get wantKeepAlive => true; // giữ state khi đổi tab

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      _loadWorks();
    }
  }

  Future<void> _loadWorks() async {
    try {
      //await Future.delayed(const Duration(seconds: 2)); // gọi API thật
      //if (!mounted) return;
      //print('🔵 LOAD WORKS START');

      final data = await WorkAssignmentService.getWorks();

  //print('🟢 WORK COUNT: ${data.length}');
  //print('🟢 FIRST ITEM: ${data.isNotEmpty ? data.first.toJson() : 'EMPTY'}');


      if (!mounted) return;

      setState(() {
        works.addAll(data);
        _loading = false;
      });

      /* setState(() {
        works.addAll([
          {
            'title': 'Kiểm tra kho hàng',
            'status': 'Đang thực hiện',
            'time': '09:00 AM',
            'content': 'Kiểm tra số lượng hàng hóa trong kho...',
          },
          {
            'title': 'Duyệt đơn hàng #456',
            'status': 'Chưa hoàn thành',
            'time': '10:30 AM',
            'content': 'Duyệt đơn hàng khách đặt online...',
          },
          {
            'title': 'Lập báo cáo tuần',
            'status': 'Hoàn thành',
            'time': '08:00 AM',
            'content': 'Tổng hợp báo cáo tuần cho quản lý...',
          },
        ]);
        _loading = false;
      }); */
    
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 5, 26, 35), Color.fromARGB(255, 15, 38, 46)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Colors.orangeAccent,
                  ),
                )
              : works.isEmpty
                  ? const Center(
                      child: Text(
                        'Không có công việc',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: works.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return WorkItemCard(item: works[index]);
                      },
                    ),
        ),
      ),
    );
  }
}
