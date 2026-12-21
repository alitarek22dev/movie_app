import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster_card.dart';
import '../cubit/browse_cubit.dart';
import '../cubit/browse_state.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<BrowseCubit, BrowseState>(
          builder: (context, state) {
            if (state is BrowseLoading || state is BrowseInitial) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryYellow,
                ),
              );
            }

            if (state is BrowseError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: AppColors.primaryYellow,
                        size: 56,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final loaded = state as BrowseLoaded;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 16),
                  child: SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: loaded.genres.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final genre = loaded.genres[index];
                        final isSelected =
                            genre.id == loaded.selectedGenre.id;

                        return GestureDetector(
                          onTap: () =>
                              context.read<BrowseCubit>().selectGenre(genre),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryYellow
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: AppColors.primaryYellow,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              genre.name,
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.primaryBlack
                                    : AppColors.primaryYellow,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: loaded.isFiltering
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryYellow,
                          ),
                        )
                      : loaded.movies.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 90),
                              child: Center(
                                child: Text(
                                  'No movies found in ${loaded.selectedGenre.name}',
                                  style: TextStyle(
                                    color:
                                        AppColors.white.withValues(alpha: 0.75),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            )
                          : GridView.builder(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 0, 16, 100),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 14,
                                mainAxisSpacing: 14,
                                childAspectRatio: 0.67,
                              ),
                              itemCount: loaded.movies.length,
                              itemBuilder: (context, index) {
                                final movie = loaded.movies[index];
                                return MoviePosterCard(
                                  title: movie.title,
                                  posterPath: movie.posterPath,
                                  rating: movie.voteAverage,
                                );
                              },
                            ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
