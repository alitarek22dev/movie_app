import '../../../../core/constants/dummy_movies.dart';
import '../../domain/repositories/browse_repository.dart';

class BrowseRepositoryImpl implements BrowseRepository {
  @override
  Future<List<GenreModel>> getGenres() async {
    return DummyMoviesData.genres;
  }

  @override
  Future<List<MovieModel>> getMoviesByGenre(int genreId) async {
    return DummyMoviesData.movies
        .where((movie) => movie.genreIds.contains(genreId))
        .toList();
  }
}
