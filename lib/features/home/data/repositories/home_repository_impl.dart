import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({HomeRemoteDataSource? remoteDataSource})
      : remoteDataSource = remoteDataSource ?? HomeRemoteDataSource();

  @override
  Future<List<MovieEntity>> getAvailableMovies() async {
    final movies = await remoteDataSource.fetchAvailableMovies();

    return List<MovieEntity>.from(movies);
  }

  @override
  Future<List<MovieEntity>> getMoviesByGenre(String genre) async {
    final movies = await remoteDataSource.fetchMoviesByGenre(genre);

    return List<MovieEntity>.from(movies);
  }
}
