import '../../../home/domain/entities/movie_entity.dart';

class CastMemberEntity {
  final String name;
  final String character;
  final String avatarUrl;

  const CastMemberEntity({
    required this.name,
    required this.character,
    required this.avatarUrl,
  });
}

class MovieDetailsEntity {
  final String id;
  final String title;
  final String year;
  final String backdropUrl;
  final String posterUrl;
  final double rating;
  final int likes;
  final int runtimeMinutes;
  final List<String> genres;
  final String summary;
  final String trailerUrl;
  final List<String> screenshots;
  final List<MovieEntity> similarMovies;
  final List<CastMemberEntity> cast;
  final bool isInWatchList;
  final bool isFavorite;

  const MovieDetailsEntity({
    required this.id,
    required this.title,
    required this.year,
    required this.backdropUrl,
    required this.posterUrl,
    required this.rating,
    required this.likes,
    required this.runtimeMinutes,
    required this.genres,
    required this.summary,
    this.trailerUrl = '',
    this.screenshots = const [],
    this.similarMovies = const [],
    this.cast = const [],
    this.isInWatchList = false,
    this.isFavorite = false,
  });

  MovieDetailsEntity copyWith({
    List<MovieEntity>? similarMovies,
    bool? isInWatchList,
    bool? isFavorite,
  }) {
    return MovieDetailsEntity(
      id: id,
      title: title,
      year: year,
      backdropUrl: backdropUrl,
      posterUrl: posterUrl,
      rating: rating,
      likes: likes,
      runtimeMinutes: runtimeMinutes,
      genres: genres,
      summary: summary,
      trailerUrl: trailerUrl,
      screenshots: screenshots,
      similarMovies: similarMovies ?? this.similarMovies,
      cast: cast,
      isInWatchList: isInWatchList ?? this.isInWatchList,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}