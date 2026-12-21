import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
    ProfileState(
      userName: (initialName != null && initialName.trim().isNotEmpty)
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

    required String userName,
    required String phone,
    required String avatarPath,
    if (!isClosed) {
      emit(
        state.copyWith(
          phone: phone.trim(),
          avatarPath: avatarPath,
        ),
      );
    }
  }
}