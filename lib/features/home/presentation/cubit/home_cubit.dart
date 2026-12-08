import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository homeRepository;

  HomeCubit({required this.homeRepository}) : super(HomeInitial());

  Future<void> loadHomeData({String genre = 'Action'}) async {
    try {
      if (!isClosed) {
        emit(HomeLoading());
      }

      final available = await homeRepository.getAvailableMovies();
      final byGenre = await homeRepository.getMoviesByGenre(genre);

      if (!isClosed) {
        emit(
          HomeLoaded(
            availableMovies: available,
            genreMovies: byGenre,
            selectedGenre: genre,
            featuredIndex: 0,
            navIndex: 0,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(HomeError(e.toString()));
      }
    }
  }

  void changeFeaturedIndex(int index) {
    final current = state;
    if (current is HomeLoaded && !isClosed) {
      emit(current.copyWith(featuredIndex: index));
    }
  }

  void changeNavIndex(int index) {
    final current = state;
    if (current is HomeLoaded && !isClosed) {
      emit(current.copyWith(navIndex: index));
    }
  }
}