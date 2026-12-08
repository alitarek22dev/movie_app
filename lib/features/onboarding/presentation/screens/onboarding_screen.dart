import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../data/models/onboarding_item.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingItem> _items = const [
    OnboardingItem(
      image: AppAssets.onboarding1,
      title: 'Find Your Next\nFavorite Movie Here',
      description:
      'Get access to a huge library of movies to suit all tastes. You will surely like it.',
      buttonLabel: 'Explore Now',
      showBackButton: false,
    ),
    OnboardingItem(
      image: AppAssets.onboarding2,
      title: 'Discover Movies',
      description:
      'Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.',
      buttonLabel: 'Next',
      showBackButton: false,
    ),
    OnboardingItem(
      image: AppAssets.onboarding3,
      title: 'Explore All Genres',
      description:
      'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
      buttonLabel: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      image: AppAssets.onboarding4,
      title: 'Create Watchlists',
      description:
      'Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.',
      buttonLabel: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      image: AppAssets.onboarding5,
      title: 'Rate, Review, and Learn',
      description:
      'Share your thoughts on the movies you\'ve watched. Dive deep into film details and help others discover great movies with your reviews.',
      buttonLabel: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      image: AppAssets.onboarding6,
      title: 'Start Watching Now',
      description: '',
      buttonLabel: 'Finish',
      showBackButton: true,
    ),
  ];

  final List<List<Color>> _onboardingGradients = [
    [
      Colors.transparent,
      AppColors.primaryBlack.withValues(alpha: 0.45),
      AppColors.primaryBlack.withValues(alpha: 0.90),
      AppColors.primaryBlack,
    ],
    [
      const Color(0xFF084250).withValues(alpha: 0.0),
      const Color(0xFF084250).withValues(alpha: 0.85),
    ],
    [
      const Color(0xFF85210E).withValues(alpha: 0.0),
      const Color(0xFF85210E).withValues(alpha: 0.85),
    ],
    [
      const Color(0xFF4C2471).withValues(alpha: 0.0),
      const Color(0xFF4C2471).withValues(alpha: 0.85),
    ],
    [
      const Color(0xFF601321).withValues(alpha: 0.0),
      const Color(0xFF601321).withValues(alpha: 0.85),
    ],
    [
      const Color(0xFF2A2C30).withValues(alpha: 0.0),
      const Color(0xFF2A2C30).withValues(alpha: 0.85),
    ],
  ];

  void _onPrimaryButtonPressed() {
    if (_currentIndex < _items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _onBackPressed() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: PageView.builder(
        controller: _pageController,
        itemCount: _items.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final item = _items[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                item.image,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: _onboardingGradients[index],
                    stops: index == 0
                        ? const [0.25, 0.55, 0.78, 1.0]
                        : const [0.45, 1.0],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      if (item.description.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.white.withValues(alpha: 0.7),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: item.buttonLabel,
                        onPressed: _onPrimaryButtonPressed,
                      ),
                      if (item.showBackButton) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: OutlinedButton(
                            onPressed: _onBackPressed,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primaryYellow,
                              side: const BorderSide(
                                color: AppColors.primaryYellow,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              'Back',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}