import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../authentication/presentation/cubit/auth_cubit.dart';
import '../../domain/repositories/profile_repository.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import 'edit_profile_widget.dart';
import 'history_tab_view.dart';
import 'watch_list_tab_view.dart';

class ProfileTabWidget extends StatelessWidget {
  const ProfileTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final displayName = context.read<AuthCubit>().currentUser?.displayName;

    return BlocProvider(
      create: (context) => ProfileCubit(
        profileRepository: context.read<ProfileRepository>(),
        initialName: displayName,
      )..loadProfile(fallbackName: displayName),
      child: const _ProfileTabBody(),
    );
  }
}

class _ProfileTabBody extends StatelessWidget {
  const _ProfileTabBody();

  Future<void> _handleExit(BuildContext context) async {
    await context.read<AuthCubit>().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
          (route) => false,
    );
  }

  void _openEditProfile(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: profileCubit,
          child: const EditProfileWidget(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          (ModalRoute.of(context)?.isCurrent ?? true) &&
          previous.status != current.status,
      listener: (context, state) {
        if (state.status == ProfileStatus.error && state.errorMessage != null) {
          final displayName =
              context.read<AuthCubit>().currentUser?.displayName;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: AppColors.red,
              action: SnackBarAction(
                label: 'Retry',
                textColor: AppColors.primaryYellow,
                onPressed: () {
                  context
                      .read<ProfileCubit>()
                      .loadProfile(fallbackName: displayName);
                },
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();
        final wishCount = state.watchList.isEmpty ? 12 : state.watchList.length;
        final historyCount =
        state.historyList.isEmpty ? 10 : state.historyList.length;

        return Column(
          children: [
            Container(
              color: AppColors.secondaryDark,
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    if (state.status == ProfileStatus.loading)
                      const LinearProgressIndicator(
                        minHeight: 2,
                        color: AppColors.primaryYellow,
                        backgroundColor: Colors.transparent,
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Column(
                                children: [
                                  CircleAvatar(
                                    radius: 44,
                                    backgroundColor: AppColors.primaryBlack,
                                    backgroundImage: AssetImage(state.avatarPath),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    state.userName,
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _StatCounter(
                                      count: wishCount,
                                      label: 'Wish List',
                                      onTap: () => cubit.selectSubTab(0),
                                    ),
                                    _StatCounter(
                                      count: historyCount,
                                      label: 'History',
                                      onTap: () => cubit.selectSubTab(1),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: SizedBox(
                                  height: 48,
                                  child: ElevatedButton(
                                    onPressed: () => _openEditProfile(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryYellow,
                                      foregroundColor: AppColors.primaryBlack,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    child: const Text(
                                      'Edit Profile',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 4,
                                child: SizedBox(
                                  height: 48,
                                  child: ElevatedButton.icon(
                                    onPressed: () => _handleExit(context),
                                    iconAlignment: IconAlignment.end,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.red,
                                      foregroundColor: AppColors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.logout_rounded,
                                      size: 20,
                                    ),
                                    label: const Text(
                                      'Exit',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _ProfileSubTabButton(
                            icon: Icons.format_list_bulleted_rounded,
                            label: 'Watch List',
                            isSelected: state.selectedSubTab == 0,
                            onTap: () => cubit.selectSubTab(0),
                          ),
                        ),
                        Expanded(
                          child: _ProfileSubTabButton(
                            icon: Icons.folder_rounded,
                            label: 'History',
                            isSelected: state.selectedSubTab == 1,
                            onTap: () => cubit.selectSubTab(1),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: state.selectedSubTab == 0
                  ? WatchListTabView(movies: state.watchList)
                  : HistoryTabView(movies: state.historyList),
            ),
          ],
        );
      },
    );
  }
}

class _StatCounter extends StatelessWidget {
  final int count;
  final String label;
  final VoidCallback onTap;

  const _StatCounter({
    required this.count,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(
            '$count',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSubTabButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ProfileSubTabButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                Icon(
                  icon,
                  color: AppColors.primaryYellow,
                  size: 26,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 3,
            color: isSelected ? AppColors.primaryYellow : Colors.transparent,
          ),
        ],
      ),
    );
  }
}