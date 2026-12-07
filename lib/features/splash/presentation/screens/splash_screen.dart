import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../authentication/presentation/cubit/auth_cubit.dart';
import '../../../authentication/presentation/cubit/auth_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _isSplashTimerFinished = false;
  bool _hasNavigated = false;
  String? _sessionErrorMessage;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), _onSplashTimerFinished);
    context.read<AuthCubit>().checkAuthStatus();
  }

  void _onSplashTimerFinished() {
    if (!mounted) return;
    _isSplashTimerFinished = true;
    _resolveState(context.read<AuthCubit>().state);
  }

  void _resolveState(AuthState state) {
    if (!mounted || !_isSplashTimerFinished || _hasNavigated) return;

    if (state is AuthSuccess) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else if (state is AuthUnauthenticated) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
    } else if (state is AuthSessionCheckError) {
      setState(() {
        _sessionErrorMessage = state.message;
      });
    }
  }

  void _retrySessionCheck() {
    context.read<AuthCubit>().checkAuthStatus();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          ModalRoute.of(context)?.isCurrent ?? true,
      listener: (context, state) => _resolveState(state),
      builder: (context, state) {
        final isRetrying = _sessionErrorMessage != null && state is AuthLoading;

        return Scaffold(
          backgroundColor: AppColors.primaryBlack,
          body: SafeArea(
            child: Column(
              children: [
                const Spacer(),
                Center(
                  child: Image.asset(
                    AppAssets.splashLogo,
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                ),
                const Spacer(),
                if (_sessionErrorMessage != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Text(
                          _sessionErrorMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.white.withValues(alpha: 0.85),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: isRetrying ? null : _retrySessionCheck,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryYellow,
                            foregroundColor: AppColors.primaryBlack,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isRetrying
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.primaryBlack,
                                  ),
                                )
                              : const Text(
                                  'Retry',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
                Image.asset(
                  AppAssets.routeLogo,
                  width: 100,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Supervised by Mohamed Nabil',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
