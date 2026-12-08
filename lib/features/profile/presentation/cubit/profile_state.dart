import '../../../home/domain/entities/movie_entity.dart';

class ProfileState {
  final String userName;
  final String phone;
  final String avatarPath;
  final int selectedSubTab;
  final List<MovieEntity> watchList;
  final List<MovieEntity> historyList;

  const ProfileState({
    required this.userName,
    required this.phone,
    required this.avatarPath,
    this.selectedSubTab = 0,
    this.watchList = const [],
    this.historyList = const [],
  });

  ProfileState copyWith({
    String? userName,
    String? phone,
    String? avatarPath,
    int? selectedSubTab,
    List<MovieEntity>? watchList,
    List<MovieEntity>? historyList,
  }) {
    return ProfileState(
      userName: userName ?? this.userName,
      phone: phone ?? this.phone,
      avatarPath: avatarPath ?? this.avatarPath,
      selectedSubTab: selectedSubTab ?? this.selectedSubTab,
      watchList: watchList ?? this.watchList,
      historyList: historyList ?? this.historyList,
    );
  }
}