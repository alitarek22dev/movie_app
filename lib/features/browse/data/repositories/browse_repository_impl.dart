import '../../../../core/constants/movie_genres.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../../domain/repositories/browse_repository.dart';
import '../datasources/browse_remote_data_source.dart';

class BrowseRepositoryImpl implements BrowseRepository {
  final BrowseRemoteDataSource remoteDataSource;

  BrowseRepositoryImpl({BrowseRemoteDataSource? remoteDataSource})
      : remoteDataSource = remoteDataSource ?? BrowseRemoteDataSource();

  @override
  Future<List<GenreModel>> getGenres() async {
    return MovieGenres.all;
  }

  @override
  Future<List<MovieEntity>> getMoviesByGenre(String genre) async {
    final movies = await remoteDataSource.fetchMoviesByGenre(genre);

    return List<MovieEntity>.from(movies);
  }
}
