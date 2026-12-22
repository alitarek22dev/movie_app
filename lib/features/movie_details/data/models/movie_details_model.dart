import '../../domain/entities/movie_details_entity.dart';

class MovieDetailsModel extends MovieDetailsEntity {
  const MovieDetailsModel({
    required super.id,
    required super.title,
    required super.year,
    required super.backdropUrl,
    required super.posterUrl,
    required super.rating,
    required super.likes,
    required super.runtimeMinutes,
    required super.genres,
    required super.summary,
    super.trailerUrl,
    super.screenshots,
    super.similarMovies,
    super.cast,
    super.isInWatchList,
    super.isFavorite,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    final genres = json['genres'];
    final cast = json['cast'];

    return MovieDetailsModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      year: json['year']?.toString() ?? '',
      backdropUrl: (json['background_image'] ??
              json['background_image_original'] ??
              json['large_cover_image'] ??
              '')
          .toString(),
      posterUrl: (json['large_cover_image'] ?? '').toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      likes: (json['like_count'] as num?)?.toInt() ?? 0,
      runtimeMinutes: (json['runtime'] as num?)?.toInt() ?? 0,
      genres: genres is List
          ? genres.map((genre) => genre.toString()).toList()
          : const [],
      summary: (json['description_full'] ?? json['summary'] ?? '').toString(),
      trailerUrl: _trailerUrl(json['yt_trailer_code']),
      screenshots: _screenshots(json),
      cast: cast is List
          ? cast
              .whereType<Map<String, dynamic>>()
              .map(
                (member) => CastMemberEntity(
                  name: member['name']?.toString() ?? '',
                  character: member['character_name']?.toString() ?? '',
                  avatarUrl: member['url_small_image']?.toString() ?? '',
                ),
              )
              .toList()
          : const [],
    );
  }

  static List<String> _screenshots(Map<String, dynamic> json) {
    const keys = [
      'large_screenshot_image1',
      'large_screenshot_image2',
      'large_screenshot_image3',
    ];

    final screenshots = <String>[];

    for (final key in keys) {
      final url = json[key]?.toString() ?? '';
      if (url.isNotEmpty) {
        screenshots.add(url);
      }
    }

    return screenshots;
  }

  static String _trailerUrl(Object? code) {
    final value = code?.toString() ?? '';

    if (value.isEmpty) {
      return '';
    }

    return 'https://www.youtube.com/watch?v=$value';
  }
}
