
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_routes.dart';
import 'core/theme/app_colors.dart';
import 'features/authentication/data/datasources/auth_remote_data_source.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/presentation/cubit/auth_cubit.dart';
import 'features/authentication/screens/forget_password.dart';
import 'features/authentication/screens/login_screen.dart';
import 'features/authentication/screens/register_screen.dart';
import 'features/browse/data/repositories/browse_repository_impl.dart';
import 'features/browse/domain/repositories/browse_repository.dart';
import 'features/home/presentation/screens/main_layout_screen.dart';
import 'features/onboarding/presentation/screens/onboarding_screen.dart';
import 'features/search/data/repositories/search_repository_impl.dart';
import 'features/search/domain/repositories/search_repository.dart';
import 'features/splash/presentation/screens/splash_screen.dart';

class MoviesApp extends StatelessWidget {
  final AuthRepository? authRepository;
  final SearchRepository? searchRepository;
  final BrowseRepository? browseRepository;

  const MoviesApp({
    super.key,
    this.authRepository,
    this.searchRepository,
    this.browseRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (_) =>
              authRepository ??
              AuthRepositoryImpl(
                remoteDataSource: AuthRemoteDataSource(),
              ),
        ),
        RepositoryProvider<SearchRepository>(
          create: (_) => searchRepository ?? SearchRepositoryImpl(),
        ),
        RepositoryProvider<BrowseRepository>(
          create: (_) => browseRepository ?? BrowseRepositoryImpl(),
        ),
      ],
      child: BlocProvider<AuthCubit>(
        create: (context) => AuthCubit(
          authRepository: context.read<AuthRepository>(),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.primaryBlack,
            fontFamily: 'Inter',
          ),
          initialRoute: AppRoutes.splash,
          routes: {
            AppRoutes.splash: (context) => const SplashScreen(),
            AppRoutes.onboarding: (context) => const OnboardingScreen(),
            AppRoutes.login: (context) => const LoginScreen(),
            AppRoutes.register: (context) => const RegisterScreen(),
            AppRoutes.forgetPassword: (context) =>
                const ForgetPasswordScreen(),
            AppRoutes.home: (context) => const MainLayoutScreen(),
          },
        ),
      ),
    );
  }
}
