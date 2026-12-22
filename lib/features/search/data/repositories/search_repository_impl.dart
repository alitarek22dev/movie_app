import '../../../home/domain/entities/movie_entity.dart';
import '../../domain/repositories/search_repository.dart';
import '../datasources/search_remote_data_source.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl({SearchRemoteDataSource? remoteDataSource})
      : remoteDataSource = remoteDataSource ?? SearchRemoteDataSource();

  @override
  Future<List<MovieEntity>> searchMovies(String query) async {
    final trimmed = query.trim();

    if (trimmed.isEmpty) {
      return const [];
    }

    final movies = await remoteDataSource.searchMovies(trimmed);

    return List<MovieEntity>.from(movies);
  }
}
