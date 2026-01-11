import 'package:flutter/material.dart';
import '../../core/models/profile_model.dart';
import '../../core/services/profile_service.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_info_card.dart';
import 'widgets/profile_action_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with AutomaticKeepAliveClientMixin {

  bool _loading = true;
  bool _loaded = false;

  ProfileModel? _profile;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    // 🔥 Load sau khi widget render lần đầu
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_loaded) {
        _loaded = true;
        _loadProfile();
      }
    });
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await ProfileService.getProfile();

      if (!mounted) return;

      setState(() {
        _profile = profile;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    ProfileHeader(profile: _profile),
                    const SizedBox(height: 10),
                    ProfileInfoCard(profile: _profile),
                    const SizedBox(height: 24),
                    const ProfileActionCard(),
                  ],
                ),
              ),
      ),
    );
  }
}
