import '../../domain/entities/movie_entity.dart';

class MovieModel extends MovieEntity {
  const MovieModel({
    required super.id,
    required super.title,
    required super.posterUrl,
    required super.rating,
    required super.genre,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    final genres = json['genres'];

    return MovieModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      posterUrl: (json['large_cover_image'] ??
              json['medium_cover_image'] ??
              '')
          .toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      genre: genres is List && genres.isNotEmpty
          ? genres.first.toString()
          : '',
    );
  }
}
