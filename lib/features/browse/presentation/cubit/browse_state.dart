import '../../../../core/constants/movie_genres.dart';
import '../../../home/domain/entities/movie_entity.dart';

abstract class BrowseState {}

class BrowseInitial extends BrowseState {}

class BrowseLoading extends BrowseState {}

class BrowseLoaded extends BrowseState {
  final List<GenreModel> genres;
  final GenreModel selectedGenre;
  final List<MovieEntity> movies;
  final bool isFiltering;

  BrowseLoaded({
    required this.genres,
    required this.selectedGenre,
    required this.movies,
    this.isFiltering = false,
  });
}

class BrowseError extends BrowseState {
  final String message;

  BrowseError(this.message);
}
