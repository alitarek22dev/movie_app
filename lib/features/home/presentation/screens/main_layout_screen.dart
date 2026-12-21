
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../browse/domain/repositories/browse_repository.dart';
import '../../../browse/presentation/cubit/browse_cubit.dart';
import '../../../browse/presentation/screens/browse_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../search/domain/repositories/search_repository.dart';
import '../../../search/presentation/cubit/search_cubit.dart';
import '../../../search/presentation/screens/search_screen.dart';
import 'home_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  final int initialIndex;

  const MainLayoutScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  late int _currentIndex;

  List<Widget> get _tabs => [
        HomeScreen(
          onSeeMore: () => _onTabSelected(2),
        ),
        const SearchScreen(),
        const BrowseScreen(),
        const ProfileScreen(),
      ];

  static const List<_NavTabItem> _navItems = [
    _NavTabItem(
      icon: Icons.home_rounded,
      activeIcon: Icons.home_rounded,
    ),
    _NavTabItem(
      icon: Icons.search_rounded,
      activeIcon: Icons.search_rounded,
    ),
    _NavTabItem(
      icon: Icons.explore_rounded,
      activeIcon: Icons.explore_rounded,
    ),
    _NavTabItem(
      icon: Icons.account_circle_outlined,
      activeIcon: Icons.account_circle,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabSelected(int index) {
    if (_currentIndex == index) return;

    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SearchCubit>(
          create: (context) => SearchCubit(
            searchRepository: context.read<SearchRepository>(),
          ),
        ),
        BlocProvider<BrowseCubit>(
          create: (context) => BrowseCubit(
            browseRepository: context.read<BrowseRepository>(),
          )..loadGenresAndMovies(),
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.primaryBlack,
        body: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: _tabs,
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 12,
              child: SafeArea(
                top: false,
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryDark,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: List.generate(_navItems.length, (index) {
                      final item = _navItems[index];
                      final isSelected = _currentIndex == index;

                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _onTabSelected(index),
                          child: Center(
                            child: Icon(
                              isSelected ? item.activeIcon : item.icon,
                              size: 28,
                              color: isSelected
                                  ? AppColors.primaryYellow
                                  : AppColors.white,
                            ),
                          ),
                        ),
                      );
                    }),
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

class _NavTabItem {
  final IconData icon;
  final IconData activeIcon;

  const _NavTabItem({
    required this.icon,
    required this.activeIcon,
  });
}
