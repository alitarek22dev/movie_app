import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/movie_entity.dart';
import 'movie_poster_card.dart';

class AvailableNowCarousel extends StatefulWidget {
  final List<MovieEntity> movies;
  final int featuredIndex;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<MovieEntity>? onMovieTap;

  const AvailableNowCarousel({
    super.key,
    required this.movies,
    required this.featuredIndex,
    required this.onPageChanged,
    this.onMovieTap,
  });

  @override
  State<AvailableNowCarousel> createState() => _AvailableNowCarouselState();
}

class _AvailableNowCarouselState extends State<AvailableNowCarousel> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: 0.62,
      initialPage: widget.featuredIndex,
    );
  }

  @override
  void didUpdateWidget(covariant AvailableNowCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.featuredIndex != widget.featuredIndex &&
        _pageController.hasClients) {
      final currentPage = _pageController.page?.round();

      if (currentPage != widget.featuredIndex) {
        _pageController.jumpToPage(widget.featuredIndex);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    if (widget.movies.isEmpty) {
      return SizedBox(height: 460 + topPadding);
    }

    final activeMovie =
    widget.movies[widget.featuredIndex % widget.movies.length];

    return SizedBox(
      height: 510 + topPadding,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Image.network(
              activeMovie.posterUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.primaryBlack,
                );
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primaryBlack.withValues(alpha: 0.65),
                    AppColors.primaryBlack.withValues(alpha: 0.22),
                    AppColors.primaryBlack.withValues(alpha: 0.68),
                    AppColors.primaryBlack.withValues(alpha: 0.94),
                    AppColors.primaryBlack,
                  ],
                  stops: const [0.0, 0.30, 0.66, 0.90, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'Available Now',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                SizedBox(
                  height: 315,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: widget.movies.length,
                    onPageChanged: widget.onPageChanged,
                    itemBuilder: (context, index) {
                      final movie = widget.movies[index];
                      final isCenter = index == widget.featuredIndex;

                      return AnimatedScale(
                        scale: isCenter ? 1.0 : 0.84,
                        duration: const Duration(milliseconds: 220),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: MoviePosterCard(
                            title: movie.title,
                            posterPath: movie.posterUrl,
                            rating: movie.rating,
                            onTap: () {
                              if (widget.onMovieTap != null) {
                                widget.onMovieTap!(movie);
                              } else {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.movieDetails,
                                  arguments: movie,
                                );
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text(
                    'Watch Now',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 0.8,
                    ),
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