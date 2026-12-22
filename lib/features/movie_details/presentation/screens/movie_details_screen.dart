import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster_card.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../../data/repositories/movie_details_repository_impl.dart';
import '../../domain/entities/movie_details_entity.dart';
import '../cubit/movie_details_cubit.dart';
import '../cubit/movie_details_state.dart';

class MovieDetailsScreen extends StatelessWidget {
  final MovieEntity movie;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MovieDetailsCubit(
        repository: MovieDetailsRepositoryImpl(),
      )..loadMovieDetails(movie),
      child: const _MovieDetailsView(),
    );
  }
}

class _MovieDetailsView extends StatelessWidget {
  const _MovieDetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
        builder: (context, state) {
          if (state is MovieDetailsInitial || state is MovieDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryYellow),
            );
          }

          if (state is MovieDetailsError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: AppColors.white),
              ),
            );
          }

          final details = (state as MovieDetailsLoaded).details;
          final cubit = context.read<MovieDetailsCubit>();

          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DetailsHeader(
                  details: details,
                  onBack: () => Navigator.pop(context),
                  onToggleWatchList: cubit.toggleWatchList,
                  onPlayTap: () {},
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        details.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          details.year,
                          style: TextStyle(
                            color: AppColors.white.withValues(alpha: 0.65),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () async {
                            final trailerUrl = details.trailerUrl;

                            if (trailerUrl.isEmpty) {
                              return;
                            }

                            final uri = Uri.parse(trailerUrl);

                            try {
                              await launchUrl(
                                uri,
                                mode: LaunchMode.externalApplication,
                              );
                            } catch (_) {
                              return;
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Watch',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _StatPill(
                              icon: Icons.favorite_rounded,
                              label: '${details.likes}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatPill(
                              icon: Icons.access_time_filled_rounded,
                              label: '${details.runtimeMinutes}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatPill(
                              icon: Icons.star_rounded,
                              label: details.rating.toStringAsFixed(1),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const _SectionTitle('Screen Shots'),
                      const SizedBox(height: 12),
                      ...details.screenshots.map(
                            (shot) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: SizedBox(
                              height: 155,
                              width: double.infinity,
                              child: Image.network(
                                shot,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  color: AppColors.secondaryDark,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (details.similarMovies.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        const _SectionTitle('Similar'),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: details.similarMovies.length,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.68,
                          ),
                          itemBuilder: (context, index) {
                            final item = details.similarMovies[index];
                            return MoviePosterCard(
                              title: item.title,
                              posterPath: item.posterUrl,
                              rating: item.rating,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.movieDetails,
                                  arguments: item,
                                );
                              },
                            );
                          },
                        ),
                      ],
                      const SizedBox(height: 22),
                      const _SectionTitle('Summary'),
                      const SizedBox(height: 10),
                      Text(
                        details.summary,
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.85),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                      if (details.cast.isNotEmpty) ...[
                        const SizedBox(height: 22),
                        const _SectionTitle('Cast'),
                        const SizedBox(height: 12),
                        ...details.cast.map(
                              (member) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _CastCard(member: member),
                          ),
                        ),
                      ],
                      if (details.genres.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        const _SectionTitle('Genres'),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: details.genres
                              .map((genre) => _GenreChip(label: genre))
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DetailsHeader extends StatelessWidget {
  final MovieDetailsEntity details;
  final VoidCallback onBack;
  final VoidCallback onToggleWatchList;
  final VoidCallback onPlayTap;

  const _DetailsHeader({
    required this.details,
    required this.onBack,
    required this.onToggleWatchList,
    required this.onPlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 410,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            details.backdropUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: AppColors.secondaryDark,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primaryBlack.withValues(alpha: 0.35),
                  AppColors.primaryBlack.withValues(alpha: 0.55),
                  AppColors.primaryBlack,
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.white,
                      size: 24,
                    ),
                    onPressed: onBack,
                  ),
                  IconButton(
                    icon: Icon(
                      details.isInWatchList
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: AppColors.white,
                      size: 28,
                    ),
                    onPressed: onToggleWatchList,
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: onPlayTap,
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryYellow,
                  border: Border.all(
                    color: AppColors.white,
                    width: 4,
                  ),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: AppColors.white,
                  size: 38,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatPill({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.secondaryDark,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primaryYellow, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CastCard extends StatelessWidget {
  final CastMemberEntity member;

  const _CastCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.secondaryDark,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 56,
              height: 56,
              child: member.avatarUrl.isNotEmpty
                  ? Image.network(
                member.avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const _CastFallback(),
              )
                  : const _CastFallback(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name : ${member.name}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Character : ${member.character}',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.78),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CastFallback extends StatelessWidget {
  const _CastFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryBlack,
      alignment: Alignment.center,
      child: const Icon(
        Icons.person_rounded,
        color: AppColors.primaryYellow,
        size: 28,
      ),
    );
  }
}

class _GenreChip extends StatelessWidget {
  final String label;

  const _GenreChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.secondaryDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppColors.white.withValues(alpha: 0.85),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}