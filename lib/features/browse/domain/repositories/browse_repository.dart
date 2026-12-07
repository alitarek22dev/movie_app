import '../../../../core/constants/dummy_movies.dart';

abstract class BrowseRepository {
  Future<List<GenreModel>> getGenres();

  Future<List<MovieModel>> getMoviesByGenre(int genreId);
}
