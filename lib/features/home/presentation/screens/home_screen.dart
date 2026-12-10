
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/available_now_carousel.dart';
import '../widgets/category_movies_section.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onSeeMore;

  const HomeScreen({
    super.key,
    this.onSeeMore,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        homeRepository: HomeRepositoryImpl(),
      )..loadHomeData(),
      child: _HomeScreenBody(
        onSeeMore: onSeeMore,
      ),
    );
  }
}

class _HomeScreenBody extends StatelessWidget {
  final VoidCallback? onSeeMore;

  const _HomeScreenBody({
    this.onSeeMore,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primaryBlack,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeInitial || state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryYellow,
                ),
              );
            }

            if (state is HomeError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(
                    color: AppColors.white,
                  ),
                ),
              );
            }

            if (state is HomeLoaded) {
              return SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AvailableNowCarousel(
                      movies: state.availableMovies,
                      featuredIndex: state.featuredIndex,
                      onPageChanged: (index) {
                        context
                            .read<HomeCubit>()
                            .changeFeaturedIndex(index);
                      },
                    ),
                    const SizedBox(height: 12),
                    Transform.translate(
                      offset: const Offset(0, -14),
                      child: CategoryMoviesSection(
                        title: state.selectedGenre,
                        movies: state.genreMovies,
                        onSeeMore: onSeeMore,
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
