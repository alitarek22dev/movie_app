import '../../../../core/constants/dummy_movies.dart';

abstract class SearchRepository {
  Future<List<MovieModel>> searchMovies(String query);
}
