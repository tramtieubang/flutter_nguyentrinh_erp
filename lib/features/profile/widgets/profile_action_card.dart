import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../change_password/change_password_screen.dart';
import '../../../core/services/auth_service.dart';

class ProfileActionCard extends StatelessWidget {
  const ProfileActionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.08),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _actionItem(
            icon: Icons.lock_outline,
            title: 'Đổi mật khẩu',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChangePasswordScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),
          _actionItem(
            icon: Icons.logout,
            title: 'Đăng xuất',
            danger: true,
            onTap: () => _confirmLogout(context),
          ),
        ],
      ),
    );
  }

  Widget _actionItem({
    required IconData icon,
    required String title,
    bool danger = false,
    required VoidCallback onTap,
  }) {
    final color = danger ? const Color(0xFFD32F2F) : const Color(0xFF203A43);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
 void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Đăng xuất'),
        content: const Text('Bạn có chắc chắn muốn đăng xuất không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            child: const Text('Đăng xuất'),
            onPressed: () async {
              // 🔴 Đóng dialog
              Navigator.pop(context);

              // 🔥 XÓA TOÀN BỘ LOCAL STORAGE
              AuthService.logout();

              // 🔁 VỀ LOGIN – KHÔNG QUAY LẠI ĐƯỢC
              if (!context.mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.login,
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

=======
  /// 🔐 Dialog xác nhận đăng xuất (ĐÓNG CHUẨN)
  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Đăng xuất'),
          content: const Text('Bạn có chắc chắn muốn đăng xuất không?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext); // ✅ đóng dialog
              },
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              child: const Text('Đăng xuất'),
              onPressed: () async {
                // 🔴 ĐÓNG DIALOG ĐÚNG CONTEXT
                Navigator.pop(dialogContext);

                // 🔥 LOGOUT (xóa local storage, token...)
                await AuthService.logout();

                if (!context.mounted) return;

                // 🔁 VỀ LOGIN – KHÔNG QUAY LẠI ĐƯỢC
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.login,
                  (route) => false,
                );
              },
            ),
          ],
        );
      },
    );
  }
>>>>>>> 606f364 (first commit)
}
