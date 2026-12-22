import '../../../../core/network/api_client.dart';
import '../../../home/data/models/movie_model.dart';
import '../models/movie_details_model.dart';

class MovieDetailsRemoteDataSource {
  static const String _detailsPath = 'movie_details.json';
  static const String _suggestionsPath = 'movie_suggestions.json';

  final ApiClient apiClient;

  MovieDetailsRemoteDataSource({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  Future<MovieDetailsModel> fetchMovieDetails(String movieId) async {
    final data = await apiClient.get(
      _detailsPath,
      query: {
        'movie_id': movieId,
        'with_images': 'true',
        'with_cast': 'true',
      },
    );

    final movie = data['movie'];

    if (movie is! Map<String, dynamic>) {
      throw const ApiException('Movie details are not available.');
    }

    return MovieDetailsModel.fromJson(movie);
  }

  Future<List<MovieModel>> fetchSimilarMovies(String movieId) async {
    final data = await apiClient.get(
      _suggestionsPath,
      query: {'movie_id': movieId},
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
