import '../../../home/domain/entities/movie_entity.dart';
import '../../domain/entities/movie_details_entity.dart';
import '../../domain/repositories/movie_details_repository.dart';
import '../datasources/movie_details_remote_data_source.dart';

class MovieDetailsRepositoryImpl implements MovieDetailsRepository {
  final MovieDetailsRemoteDataSource remoteDataSource;

  MovieDetailsRepositoryImpl({MovieDetailsRemoteDataSource? remoteDataSource})
      : remoteDataSource = remoteDataSource ?? MovieDetailsRemoteDataSource();

  @override
  Future<MovieDetailsEntity> getMovieDetails(MovieEntity movie) async {
    final details = await remoteDataSource.fetchMovieDetails(movie.id);
    final similar = await remoteDataSource.fetchSimilarMovies(movie.id);

    return details.copyWith(
      similarMovies: List<MovieEntity>.from(similar),
    );
  }
}
