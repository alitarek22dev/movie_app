import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<UserProfileEntity> loadProfile({
    String? fallbackName,
  }) {
    return remoteDataSource.loadProfile(
      fallbackName: fallbackName,
    );
  }

  @override
  Future<UserProfileEntity> updateProfile({
    required String userName,
    required String phone,
    required String avatarPath,
  }) {
    return remoteDataSource.updateProfile(
      userName: userName,
      phone: phone,
      avatarPath: avatarPath,
    );
  }
}
