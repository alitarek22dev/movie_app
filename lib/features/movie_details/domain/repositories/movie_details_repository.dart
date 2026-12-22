import '../../../home/domain/entities/movie_entity.dart';
import '../entities/movie_details_entity.dart';

abstract class MovieDetailsRepository {
  Future<MovieDetailsEntity> getMovieDetails(MovieEntity movie);
}