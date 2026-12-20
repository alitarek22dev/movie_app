import '../entities/user_profile_entity.dart';

abstract class ProfileRepository {
  Future<UserProfileEntity> loadProfile({
    String? fallbackName,
  });

  Future<UserProfileEntity> updateProfile({
    required String userName,
    required String phone,
    required String avatarPath,
  });
}
