import '../../../../core/network/api_client.dart';
import '../../../home/data/models/movie_model.dart';

class SearchRemoteDataSource {
  static const String _listMoviesPath = 'list_movies.json';

  final ApiClient apiClient;

  SearchRemoteDataSource({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  Future<List<MovieModel>> searchMovies(
    String query, {
    int limit = 20,
  }) async {
    final data = await apiClient.get(
      _listMoviesPath,
      query: {
        'limit': '$limit',
        'query_term': query,
      },
    );

    final movies = data['movies'];

    if (movies is! List) {
      return const [];
    }

    return movies
        .whereType<Map<String, dynamic>>()
        .map(MovieModel.fromJson)
        .toList();
  }
}
