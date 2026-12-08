import '../entities/movie_entity.dart';

abstract class HomeRepository {
  Future<List<MovieEntity>> getAvailableMovies();
  Future<List<MovieEntity>> getMoviesByGenre(String genre);
}