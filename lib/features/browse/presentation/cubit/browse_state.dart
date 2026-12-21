import '../../../../core/constants/dummy_movies.dart';

abstract class BrowseState {}

class BrowseInitial extends BrowseState {}

class BrowseLoading extends BrowseState {}

class BrowseLoaded extends BrowseState {
  final List<GenreModel> genres;
  final GenreModel selectedGenre;
  final List<MovieModel> movies;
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
