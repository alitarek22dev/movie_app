import '../../domain/entities/user_profile_entity.dart';

class UserProfileModel extends UserProfileEntity {
  const UserProfileModel({
    required super.userName,
    required super.phone,
    required super.avatarPath,
  });

  factory UserProfileModel.fromMap(
    Map<String, dynamic> map, {
    required UserProfileEntity fallback,
  }) {
    final rawName = map['userName'] as String?;
    final rawPhone = map['phone'] as String?;
    final rawAvatar = map['avatarPath'] as String?;

    return UserProfileModel(
      userName: (rawName != null && rawName.trim().isNotEmpty)
          ? rawName.trim()
          : fallback.userName,
      phone: rawPhone ?? fallback.phone,
      avatarPath: (rawAvatar != null && rawAvatar.trim().isNotEmpty)
          ? rawAvatar
          : fallback.avatarPath,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userName': userName,
      'phone': phone,
      'avatarPath': avatarPath,
    };
  }
}
