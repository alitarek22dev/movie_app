import '../../../../core/constants/dummy_movies.dart';
import '../../domain/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  @override
  Future<List<MovieModel>> searchMovies(String query) async {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return const [];
    }

    return DummyMoviesData.movies.where((movie) {
      final matchesTitle = movie.title.toLowerCase().contains(normalized);
      final matchesKeyword = movie.keywords.any(
        (keyword) => keyword.toLowerCase().contains(normalized),
      );
      return matchesTitle || matchesKeyword;
    }).toList();
  }
}
