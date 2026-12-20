import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository profileRepository;

  ProfileCubit({
    required this.profileRepository,
    String? initialName,
  }) : super(
          ProfileState(
            userName: (initialName != null && initialName.trim().isNotEmpty)
                ? initialName.trim()
                : UserProfileEntity.defaultUserName,
            phone: UserProfileEntity.defaultPhone,
            avatarPath: UserProfileEntity.defaultAvatarPath,
          ),
        );

  static const List<String> availableAvatars = [
    'assets/avatars/avatar (1).png',
    'assets/avatars/avatar (2).png',
    'assets/avatars/avatar (3).png',
    'assets/avatars/avatar (4).png',
    'assets/avatars/avatar (5).png',
    'assets/avatars/avatar (6).png',
    'assets/avatars/avatar (7).png',
    'assets/avatars/avatar (8).png',
    'assets/avatars/avatar (9).png',
  ];

  void selectSubTab(int index) {
    if (!isClosed) {
      emit(state.copyWith(selectedSubTab: index));
    }
  }

  Future<void> loadProfile({String? fallbackName}) async {
    if (state.status == ProfileStatus.loading) return;

    if (!isClosed) {
      emit(
        state.copyWith(
          status: ProfileStatus.loading,
          clearError: true,
        ),
      );
    }

    try {
      final profile = await profileRepository.loadProfile(
        fallbackName: fallbackName,
      );

      if (!isClosed) {
        emit(
          state.copyWith(
            userName: profile.userName,
            phone: profile.phone,
            avatarPath: profile.avatarPath,
            status: ProfileStatus.loaded,
            clearError: true,
          ),
        );
      }
    } on ProfileFailure catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: ProfileStatus.error,
            errorMessage: e.message,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: ProfileStatus.error,
            errorMessage: 'Failed to load profile. Please try again.',
          ),
        );
      }
    }
  }

  Future<void> updateProfile({
    required String userName,
    required String phone,
    required String avatarPath,
  }) async {
    if (state.status == ProfileStatus.updating) return;

    final resolvedName =
        userName.trim().isEmpty ? state.userName : userName.trim();

    if (!isClosed) {
      emit(
        state.copyWith(
          status: ProfileStatus.updating,
          clearError: true,
        ),
      );
    }

    try {
      final updated = await profileRepository.updateProfile(
        userName: resolvedName,
        phone: phone.trim(),
        avatarPath: avatarPath,
      );

      if (!isClosed) {
        emit(
          state.copyWith(
            userName: updated.userName,
            phone: updated.phone,
            avatarPath: updated.avatarPath,
            status: ProfileStatus.updateSuccess,
            clearError: true,
          ),
        );
      }
    } on ProfileFailure catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: ProfileStatus.error,
            errorMessage: e.message,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: ProfileStatus.error,
            errorMessage: 'Failed to update profile. Please try again.',
          ),
        );
      }
    }
  }
}
