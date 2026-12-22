import '../../../../core/network/api_client.dart';
import '../models/movie_model.dart';

class HomeRemoteDataSource {
  static const String _listMoviesPath = 'list_movies.json';

  final ApiClient apiClient;

  HomeRemoteDataSource({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  Future<List<MovieModel>> fetchAvailableMovies({int limit = 10}) async {
    final data = await apiClient.get(
      _listMoviesPath,
      query: {
        'limit': '$limit',
        'sort_by': 'date_added',
      },
    );

    return _toMovies(data);
  }

  Future<List<MovieModel>> fetchMoviesByGenre(
    String genre, {
    int limit = 10,
  }) async {
    final data = await apiClient.get(
      _listMoviesPath,
      query: {
        'limit': '$limit',
        'genre': genre,
        'sort_by': 'rating',
      },
    );

    return _toMovies(data);
  }

  List<MovieModel> _toMovies(Map<String, dynamic> data) {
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
