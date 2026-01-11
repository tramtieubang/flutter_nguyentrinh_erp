import 'package:flutter/material.dart';
import '../../../core/models/profile_model.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileModel? profile;

  const ProfileHeader({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF203A43), Color(0xFF2C5364)],
            ),
          ),
          child: const Icon(Icons.person, size: 50, color: Colors.white),
        ),
        const SizedBox(height: 0),
        Text(
          profile?.name ?? '',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
       /*  const SizedBox(height: 0),
        Text(
          profile?.department ?? '',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ), */
        const SizedBox(height: 14),
      ],
    );
  }
}
