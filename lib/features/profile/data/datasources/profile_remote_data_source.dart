import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_profile_entity.dart';
import '../models/user_profile_model.dart';

class ProfileRemoteDataSource {
  static const String _usersCollection = 'users';
  static const String defaultUserName = UserProfileEntity.defaultUserName;
  static const String defaultPhone = UserProfileEntity.defaultPhone;
  static const String defaultAvatarPath = UserProfileEntity.defaultAvatarPath;

  final FirebaseFirestore? _firestore;
  final FirebaseAuth? _firebaseAuth;

  ProfileRemoteDataSource({
    this._firestore,
    this._firebaseAuth,
  });

  FirebaseFirestore get _firestoreInstance =>
      _firestore ?? FirebaseFirestore.instance;

  FirebaseAuth get _authInstance => _firebaseAuth ?? FirebaseAuth.instance;

  User _requireCurrentUser() {
    final user = _authInstance.currentUser;
    if (user == null) {
      throw const ProfileFailure(
        'No authenticated user found. Please log in again.',
      );
    }
    return user;
  }

  UserProfileModel _buildDefaultProfile({
    required User user,
    String? fallbackName,
  }) {
    final candidateName = fallbackName?.trim().isNotEmpty == true
        ? fallbackName!.trim()
        : (user.displayName?.trim().isNotEmpty == true
            ? user.displayName!.trim()
            : defaultUserName);

    return UserProfileModel(
      userName: candidateName,
      phone: defaultPhone,
      avatarPath: defaultAvatarPath,
    );
  }

  Future<T> _runProfileCall<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on ProfileFailure {
      rethrow;
    } on FirebaseException catch (e) {
      throw ProfileFailure(_mapFirestoreError(e));
    } catch (_) {
      throw const ProfileFailure(
        'Unable to sync profile data. Please try again.',
      );
    }
  }

  String _mapFirestoreError(FirebaseException exception) {
    switch (exception.code.toLowerCase()) {
      case 'permission-denied':
        return 'You do not have permission to access this profile.';
      case 'unavailable':
      case 'network-request-failed':
        return 'Network error. Please check your connection and try again.';
      case 'deadline-exceeded':
        return 'Request timed out. Please try again.';
      case 'unauthenticated':
        return 'Session expired. Please log in again.';
      default:
        return 'Failed to sync profile data. Please try again.';
    }
  }

  Future<UserProfileEntity> loadProfile({
    String? fallbackName,
  }) {
    return _runProfileCall(() async {
      final user = _requireCurrentUser();
      final docRef =
          _firestoreInstance.collection(_usersCollection).doc(user.uid);
      final snapshot = await docRef.get();
      final defaultProfile = _buildDefaultProfile(
        user: user,
        fallbackName: fallbackName,
      );

      final data = snapshot.data();
      if (!snapshot.exists || data == null) {
        await docRef.set(defaultProfile.toMap(), SetOptions(merge: true));
        return defaultProfile;
      }

      final missingFields = <String, dynamic>{};
      if (!data.containsKey('userName')) {
        missingFields['userName'] = defaultProfile.userName;
      }
      if (!data.containsKey('phone')) {
        missingFields['phone'] = defaultProfile.phone;
      }
      if (!data.containsKey('avatarPath')) {
        missingFields['avatarPath'] = defaultProfile.avatarPath;
      }

      if (missingFields.isNotEmpty) {
        await docRef.set(missingFields, SetOptions(merge: true));
      }

      return UserProfileModel.fromMap(
        data,
        fallback: defaultProfile,
      );
    });
  }

  Future<UserProfileEntity> updateProfile({
    required String userName,
    required String phone,
    required String avatarPath,
  }) {
    return _runProfileCall(() async {
      final user = _requireCurrentUser();
      final docRef =
          _firestoreInstance.collection(_usersCollection).doc(user.uid);

      final updatedProfile = UserProfileModel(
        userName: userName.trim(),
        phone: phone.trim(),
        avatarPath: avatarPath,
      );

      await docRef.set(
        updatedProfile.toMap(),
        SetOptions(merge: true),
      );

      return updatedProfile;
    });
  }
}
