import '../../../../core/network/api_client.dart';
import '../../../home/data/models/movie_model.dart';

class BrowseRemoteDataSource {
  static const String _listMoviesPath = 'list_movies.json';

  final ApiClient apiClient;

  BrowseRemoteDataSource({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  Future<List<MovieModel>> fetchMoviesByGenre(
    String genre, {
    int limit = 20,
    int page = 1,
  }) async {
    final data = await apiClient.get(
      _listMoviesPath,
      query: {
        'limit': '$limit',
        'page': '$page',
        'genre': genre,
        'sort_by': 'rating',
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
