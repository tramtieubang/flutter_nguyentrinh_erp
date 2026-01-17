import 'package:flutter/material.dart';
import 'widgets/home_header.dart';
import 'widgets/statistic_card.dart';
import 'widgets/feature_grid.dart';
import '../../core/storage/local_storage.dart';
import '../../core/models/user_model.dart';
import '../../core/models/work_status_model.dart';
import '../../core/services/work_assignment_service.dart';

class HomeScreen extends StatefulWidget {
  final void Function(int index, {int? statusId})? onChangeTab;

  const HomeScreen({
    super.key,
    this.onChangeTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  bool _loading = true;
  String _name = 'Người dùng';
  List<WorkStatus> _statuses = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// 🔹 Load name trực tiếp từ UserModel + trạng thái công việc
  Future<void> _loadData() async {
    try {
      // Lấy user đã lưu sau login
      final UserModel? user = await LocalStorage.getUser();

      // Lấy danh sách trạng thái công việc
      final List<WorkStatus> statuses = await _loadStatistic();

      if (!mounted) return;

      setState(() {
        // ưu tiên: profile.name → username → fallback
        _name = user?.profile?.name.isNotEmpty == true
            ? user!.profile!.name
            : user?.username ?? 'Người dùng';

        _statuses = statuses;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      debugPrint('Error loading data: $e');
    }
  }

  /// 🔹 Lấy danh sách trạng thái công việc từ service
  Future<List<WorkStatus>> _loadStatistic() async {
    try {
      return await WorkAssignmentService.getStatusCounts();
    } catch (_) {
      // fallback nếu API lỗi
      return [
        WorkStatus(id: 1, name: 'Chưa hoàn thành', count: 12, color: '#f39c12'),
        WorkStatus(id: 2, name: 'Hoàn thành', count: 8, color: '#00a65a'),
        WorkStatus(id: 3, name: 'Trễ hạn', count: 3, color: '#dd4b39'),
      ];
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
            colors: [
              Color.fromARGB(255, 5, 26, 35),
              Color.fromARGB(255, 15, 38, 46),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.orange),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(
                        name: _name,
                        subtitle: 'Hệ thống quản lý nội bộ',
                      ),
                      const SizedBox(height: 20),

                      /// 🔥 STATISTIC CARD → ĐỔI TAB WORK
                      StatisticCard(
                        statuses: _statuses,
                        onTapStatus: (statusId) {
                          widget.onChangeTab?.call(
                            2, // tab Work
                            statusId: statusId,
                          );
                        },
                      ),

                      const SizedBox(height: 28),
                      const Text(
                        'Chức năng',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),

                      FeatureGrid(
                        onChangeTab: widget.onChangeTab,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
