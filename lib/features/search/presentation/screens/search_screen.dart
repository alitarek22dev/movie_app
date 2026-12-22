import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster_card.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, _) {
                  return TextField(
                    controller: _searchController,
                    onChanged: (text) =>
                        context.read<SearchCubit>().onQueryChanged(text),
                    onSubmitted: (text) =>
                        context.read<SearchCubit>().searchMovies(text),
                    textInputAction: TextInputAction.search,
                    cursorColor: AppColors.primaryYellow,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.6),
                        fontSize: 16,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.white,
                        size: 24,
                      ),
                      suffixIcon: value.text.isNotEmpty
                          ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          context.read<SearchCubit>().clearSearch();
                        },
                        icon: const Icon(
                          Icons.close_rounded,
                          color: AppColors.white,
                          size: 20,
                        ),
                      )
                          : null,
                      filled: true,
                      fillColor: AppColors.secondaryDark,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryYellow,
                      ),
                    );
                  }

                  if (state is SearchError) {
                    return _buildStatusMessage(
                      icon: Icons.error_outline_rounded,
                      message: state.message,
                    );
                  }

                  if (state is SearchEmpty) {
                    return _buildStatusMessage(
                      icon: Icons.movie_filter_outlined,
                      message: 'No movies found for "${state.query}"',
                    );
                  }

                  if (state is SearchLoaded) {
                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.67,
                      ),
                      itemCount: state.movies.length,
                      itemBuilder: (context, index) {
                        final movie = state.movies[index];
                        return MoviePosterCard(
                          title: movie.title,
                          posterPath: movie.posterUrl,
                          rating: movie.rating,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.movieDetails,
                              arguments: movie,
                            );
                          },
                        );
                      },
                    );
                  }

                  return _buildStatusMessage(
                    icon: Icons.search_rounded,
                    message: 'Search for movies by title',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusMessage({
    required IconData icon,
    required String message,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 90, left: 24, right: 24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.primaryYellow.withValues(alpha: 0.8),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white.withValues(alpha: 0.75),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
