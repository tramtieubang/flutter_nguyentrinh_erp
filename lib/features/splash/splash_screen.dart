import 'package:flutter/material.dart';
import '../../core/services/auth_service.dart';
import '../../core/storage/local_storage.dart';
import '../../config/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuth();
    });
  }

  /// ================= CHECK AUTH =================
  Future<void> _checkAuth() async {
    // ⏳ cho splash mượt
    await Future.delayed(const Duration(milliseconds: 600));

    final isValid = await AuthService.verifyToken();
    if (!mounted) return;

    _navigate(isValid);
  }

  /// ================= NAVIGATION (SYNC) =================
  void _navigate(bool isValid) {
    if (!mounted) return;

    if (isValid) {
      // ✅ token hợp lệ → MAIN
      Navigator.of(context)
          .pushReplacementNamed(Routes.main);
    } else {
      // ❌ token không tồn tại / sai / hết hạn
      LocalStorage.clearAll();
      Navigator.of(context)
          .pushReplacementNamed(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
