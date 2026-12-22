import '../../../../core/constants/movie_genres.dart';
import '../../../home/domain/entities/movie_entity.dart';

abstract class BrowseRepository {
  Future<List<GenreModel>> getGenres();

  Future<List<MovieEntity>> getMoviesByGenre(String genre);
}
