class ProfileFailure implements Exception {
  final String message;

  const ProfileFailure(this.message);

  @override
  String toString() => message;
}

class UserProfileEntity {
  static const String defaultUserName = 'John Safwat';
  static const String defaultPhone = '01200000000';
  static const String defaultAvatarPath = 'assets/avatars/avatar (1).png';

  final String userName;
  final String phone;
  final String avatarPath;

  const UserProfileEntity({
    required this.userName,
    required this.phone,
    required this.avatarPath,
  });
}
