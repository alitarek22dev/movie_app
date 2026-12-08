import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class SearchTabWidget extends StatelessWidget {
  const SearchTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Search',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              style: const TextStyle(color: AppColors.white),
              cursorColor: AppColors.primaryYellow,
              decoration: InputDecoration(
                hintText: 'Search movies...',
                hintStyle: TextStyle(
                  color: AppColors.white.withValues(alpha: 0.55),
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.primaryYellow,
                ),
                filled: true,
                fillColor: AppColors.secondaryDark,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: Center(
                child: Text(
                  'Search for your favorite movies',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.7),
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}