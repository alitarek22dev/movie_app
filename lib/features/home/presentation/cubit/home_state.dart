import '../../domain/entities/movie_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<MovieEntity> availableMovies;
  final List<MovieEntity> genreMovies;
  final String selectedGenre;
  final int featuredIndex;
  final int navIndex;

  HomeLoaded({
    required this.availableMovies,
    required this.genreMovies,
    required this.selectedGenre,
    required this.featuredIndex,
    required this.navIndex,
  });

  HomeLoaded copyWith({
    List<MovieEntity>? availableMovies,
    List<MovieEntity>? genreMovies,
    String? selectedGenre,
    int? featuredIndex,
    int? navIndex,
  }) {
    return HomeLoaded(
      availableMovies: availableMovies ?? this.availableMovies,
      genreMovies: genreMovies ?? this.genreMovies,
      selectedGenre: selectedGenre ?? this.selectedGenre,
      featuredIndex: featuredIndex ?? this.featuredIndex,
      navIndex: navIndex ?? this.navIndex,
    );
  }
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}