import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/available_now_carousel.dart';
import '../widgets/browse_tab_widget.dart';
import '../widgets/category_movies_section.dart';
import '../widgets/home_bottom_nav_bar.dart';
import '../../../profile/presentation/widgets/profile_tab_widget.dart';
import '../widgets/search_tab_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        homeRepository: HomeRepositoryImpl(),
      )..loadHomeData(),
      child: const _HomeScreenBody(),
    );
  }
}

class _HomeScreenBody extends StatelessWidget {
  const _HomeScreenBody();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primaryBlack,
        extendBody: true,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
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
                  style: const TextStyle(color: AppColors.white),
                ),
              );
            }

            final loaded = state as HomeLoaded;

            switch (loaded.navIndex) {
              case 1:
                return const SearchTabWidget();
              case 2:
                return const BrowseTabWidget();
              case 3:
                return const ProfileTabWidget();
              case 0:
              default:
                return SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 96),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AvailableNowCarousel(
                        movies: loaded.availableMovies,
                        featuredIndex: loaded.featuredIndex,
                        onPageChanged: (index) {
                          context.read<HomeCubit>().changeFeaturedIndex(index);
                        },
                      ),
                      const SizedBox(height: 12),
                      Transform.translate(
                        offset: const Offset(0, -14),
                        child: CategoryMoviesSection(
                          title: loaded.selectedGenre,
                          movies: loaded.genreMovies,
                          onSeeMore: () {
                            context.read<HomeCubit>().changeNavIndex(2);
                          },
                        ),
                      ),
                    ],
                  ),
                );
            }
          },
        ),
        bottomNavigationBar: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final navIndex = state is HomeLoaded ? state.navIndex : 0;
            return HomeBottomNavBar(
              currentIndex: navIndex,
              onTap: (index) {
                context.read<HomeCubit>().changeNavIndex(index);
              },
            );
          },
        ),
      ),
    );
  }
}