import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileTabWidget extends StatelessWidget {
  const ProfileTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 96),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 42,
              backgroundColor: AppColors.secondaryDark,
              child: Icon(
                Icons.person_rounded,
                size: 44,
                color: AppColors.primaryYellow,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Profile',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _ProfileTile(
              icon: Icons.bookmark_outline_rounded,
              title: 'Watchlist',
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _ProfileTile(
              icon: Icons.history_rounded,
              title: 'Watch History',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      tileColor: AppColors.secondaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      leading: Icon(icon, color: AppColors.primaryYellow),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: AppColors.white.withValues(alpha: 0.6),
      ),
    );
  }
}