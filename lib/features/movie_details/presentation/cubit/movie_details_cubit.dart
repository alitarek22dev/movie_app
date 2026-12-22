import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_details_repository.dart';
import 'movie_details_state.dart';

class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final MovieDetailsRepository repository;

  MovieDetailsCubit({required this.repository}) : super(MovieDetailsInitial());

  Future<void> loadMovieDetails(MovieEntity movie) async {
    if (!isClosed) emit(MovieDetailsLoading());
    try {
      final details = await repository.getMovieDetails(movie);
      if (!isClosed) emit(MovieDetailsLoaded(details));
    } catch (e) {
      if (!isClosed) emit(MovieDetailsError(e.toString()));
    }
  }

  void toggleWatchList() {
    final current = state;
    if (current is MovieDetailsLoaded && !isClosed) {
      emit(
        MovieDetailsLoaded(
          current.details.copyWith(
            isInWatchList: !current.details.isInWatchList,
          ),
        ),
      );
    }
  }

  void toggleFavorite() {
    final current = state;
    if (current is MovieDetailsLoaded && !isClosed) {
      emit(
        MovieDetailsLoaded(
          current.details.copyWith(
            isFavorite: !current.details.isFavorite,
          ),
        ),
      );
    }
  }
}