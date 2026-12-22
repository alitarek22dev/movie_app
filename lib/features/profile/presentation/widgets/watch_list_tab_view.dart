import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../../../home/presentation/widgets/movie_poster_card.dart';

class WatchListTabView extends StatelessWidget {
  final List<MovieEntity> movies;

  const WatchListTabView({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return Center(
        child: Image.asset(
          AppAssets.emptyWatchList,
          width: 124,
          height: 124,
          fit: BoxFit.contain,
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