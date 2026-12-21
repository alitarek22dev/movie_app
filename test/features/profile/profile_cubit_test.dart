import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/features/profile/data/models/user_profile_model.dart';
import 'package:movie_app/features/profile/domain/entities/user_profile_entity.dart';
import 'package:movie_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:movie_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:movie_app/features/profile/presentation/cubit/profile_state.dart';

class _FakeProfileRepository implements ProfileRepository {
  UserProfileEntity? profileToReturn;
  Object? errorToThrow;
  UserProfileEntity? lastUpdatedProfile;
  int loadCalls = 0;

  @override
  Future<UserProfileEntity> loadProfile({String? fallbackName}) async {
    loadCalls++;
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    return profileToReturn ??
        UserProfileEntity(
          userName: fallbackName ?? UserProfileEntity.defaultUserName,
          phone: UserProfileEntity.defaultPhone,
          avatarPath: UserProfileEntity.defaultAvatarPath,
        );
  }

  @override
  Future<UserProfileEntity> updateProfile({
    required String userName,
    required String phone,
    required String avatarPath,
  }) async {
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    final updated = UserProfileEntity(
      userName: userName,
      phone: phone,
      avatarPath: avatarPath,
    );
    lastUpdatedProfile = updated;
    profileToReturn = updated;
    return updated;
  }
}

void main() {
  group('UserProfileModel', () {
    const fallback = UserProfileEntity(
      userName: 'Default User',
      phone: '01200000000',
      avatarPath: 'assets/avatars/avatar (1).png',
    );

    test('loads existing saved fields instead of defaults', () {
      final model = UserProfileModel.fromMap(
        {
          'userName': 'Ali Tarek',
          'phone': '01012345678',
          'avatarPath': 'assets/avatars/avatar (5).png',
        },
        fallback: fallback,
      );

      expect(model.userName, 'Ali Tarek');
      expect(model.phone, '01012345678');
      expect(model.avatarPath, 'assets/avatars/avatar (5).png');
    });

    test('falls back only for missing fields', () {
      final model = UserProfileModel.fromMap(
        {
          'userName': 'Ali Tarek',
        },
        fallback: fallback,
      );

      expect(model.userName, 'Ali Tarek');
      expect(model.phone, fallback.phone);
      expect(model.avatarPath, fallback.avatarPath);
    });
  });

  group('ProfileCubit', () {
    test('loadProfile emits loading then loaded with repository data', () async {
      final repo = _FakeProfileRepository()
        ..profileToReturn = const UserProfileEntity(
          userName: 'Sara Ahmed',
          phone: '01122334455',
          avatarPath: 'assets/avatars/avatar (3).png',
        );

      final cubit = ProfileCubit(profileRepository: repo);
      final statuses = <ProfileStatus>[];
      final sub = cubit.stream.listen((s) => statuses.add(s.status));

      await cubit.loadProfile();
      await Future<void>.delayed(Duration.zero);

      expect(statuses, [ProfileStatus.loading, ProfileStatus.loaded]);
      expect(cubit.state.userName, 'Sara Ahmed');
      expect(cubit.state.phone, '01122334455');
      expect(cubit.state.avatarPath, 'assets/avatars/avatar (3).png');
      expect(repo.loadCalls, 1);

      await sub.cancel();
      await cubit.close();
    });

    test('loadProfile emits error when repository throws ProfileFailure',
        () async {
      final repo = _FakeProfileRepository()
        ..errorToThrow = const ProfileFailure('Network error.');

      final cubit = ProfileCubit(profileRepository: repo);
      await cubit.loadProfile();

      expect(cubit.state.status, ProfileStatus.error);
      expect(cubit.state.errorMessage, 'Network error.');

      await cubit.close();
    });

    test('updateProfile saves values and emits updateSuccess', () async {
      final repo = _FakeProfileRepository();
      final cubit = ProfileCubit(profileRepository: repo);

      final statuses = <ProfileStatus>[];
      final sub = cubit.stream.listen((s) => statuses.add(s.status));

      await cubit.updateProfile(
        userName: '  Omar Ali ',
        phone: ' 01555555555 ',
        avatarPath: 'assets/avatars/avatar (7).png',
      );
      await Future<void>.delayed(Duration.zero);

      expect(statuses, [ProfileStatus.updating, ProfileStatus.updateSuccess]);
      expect(cubit.state.userName, 'Omar Ali');
      expect(cubit.state.phone, '01555555555');
      expect(cubit.state.avatarPath, 'assets/avatars/avatar (7).png');
      expect(repo.lastUpdatedProfile?.avatarPath, 'assets/avatars/avatar (7).png');

      await sub.cancel();
      await cubit.close();
    });

    test('updateProfile preserves existing state on failure', () async {
      final repo = _FakeProfileRepository()
        ..profileToReturn = const UserProfileEntity(
          userName: 'Existing Name',
          phone: '01000000001',
          avatarPath: 'assets/avatars/avatar (2).png',
        );

      final cubit = ProfileCubit(profileRepository: repo);
      await cubit.loadProfile();

      repo.errorToThrow = const ProfileFailure('Permission denied');
      await cubit.updateProfile(
        userName: 'New Name',
        phone: '01999999999',
        avatarPath: 'assets/avatars/avatar (9).png',
      );

      expect(cubit.state.status, ProfileStatus.error);
      expect(cubit.state.errorMessage, 'Permission denied');
      expect(cubit.state.userName, 'Existing Name');
      expect(cubit.state.phone, '01000000001');
      expect(cubit.state.avatarPath, 'assets/avatars/avatar (2).png');

      await cubit.close();
    });
  });
}
