import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../../../home/presentation/widgets/movie_poster_card.dart';

class HistoryTabView extends StatelessWidget {
  final List<MovieEntity> movies;

  const HistoryTabView({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.folder_open_rounded,
              size: 72,
              color: AppColors.primaryYellow.withValues(alpha: 0.85),
            ),
            const SizedBox(height: 12),
            Text(
              'No Watch History Yet',
              style: TextStyle(
                color: AppColors.white.withValues(alpha: 0.75),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: movies.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.68,
      ),
      itemBuilder: (context, index) {
        return MoviePosterCard(
          title: movies[index].title,
          posterPath: movies[index].posterUrl,
          rating: movies[index].rating,
        );
      },
    );
  }
}