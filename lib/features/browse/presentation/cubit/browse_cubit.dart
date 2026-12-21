import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dummy_movies.dart';
import '../../domain/repositories/browse_repository.dart';
import 'browse_state.dart';

class BrowseCubit extends Cubit<BrowseState> {
  final BrowseRepository browseRepository;

  BrowseCubit({
    required this.browseRepository,
  }) : super(BrowseInitial());

  Future<void> loadGenresAndMovies() async {
    try {
      if (!isClosed) {
        emit(BrowseLoading());
      }

      final genres = await browseRepository.getGenres();
      if (isClosed) return;

      if (genres.isEmpty) {
        emit(BrowseError('No genres available.'));
        return;
      }

      final initialGenre = genres.first;
      final movies = await browseRepository.getMoviesByGenre(initialGenre.id);
      if (isClosed) return;

      emit(
        BrowseLoaded(
          genres: genres,
          selectedGenre: initialGenre,
          movies: movies,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(BrowseError('Failed to load movies. Please try again.'));
      }
    }
  }

  Future<void> selectGenre(GenreModel genre) async {
    final currentState = state;
    if (currentState is! BrowseLoaded) return;
    if (currentState.selectedGenre.id == genre.id) return;

    try {
      if (!isClosed) {
        emit(
          BrowseLoaded(
            genres: currentState.genres,
            selectedGenre: genre,
            movies: currentState.movies,
            isFiltering: true,
          ),
        );
      }

      final movies = await browseRepository.getMoviesByGenre(genre.id);
      if (isClosed) return;

      emit(
        BrowseLoaded(
          genres: currentState.genres,
          selectedGenre: genre,
          movies: movies,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(BrowseError('Failed to filter movies. Please try again.'));
      }
    }
  }
}
