import 'package:flutter/material.dart';
import 'widgets/home_header.dart';
import 'widgets/statistic_card.dart';
import 'widgets/feature_grid.dart';
import '../../core/storage/local_storage.dart';
import '../../core/models/profile_model.dart';
import '../../core/models/work_status_model.dart';
import '../../core/services/work_assignment_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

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

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([_loadProfile(), _loadStatistic()]);
      if (!mounted) return;

      setState(() {
        _name = results[0] as String;
        _statuses = results[1] as List<WorkStatus>;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<String> _loadProfile() async {
    final ProfileModel? profile = await LocalStorage.getProfile();
    return profile?.name ?? profile?.username ?? 'Người dùng';
  }

  Future<List<WorkStatus>> _loadStatistic() async {
    try {
      return await WorkAssignmentService.getStatusCounts();
    } catch (_) {
      // fallback data nếu API lỗi
      return [
        WorkStatus(id: 1, name: 'Chưa hoàn thành', count: 12, color: '#f39c12'),
        WorkStatus(id: 2, name: 'Hoàn thành', count: 8, color: '#00a65a'),
        WorkStatus(id: 3, name: 'Thông báo', count: 3, color: '#dd4b39'),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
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
              ? const Center(child: CircularProgressIndicator(color: Colors.orange))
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
                      StatisticCard(statuses: _statuses),
                      const SizedBox(height: 28),
                      const Text(
                        'Chức năng',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      const FeatureGrid(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
