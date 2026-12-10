class MovieEntity {
  final String id;
  final String title;
  final String posterUrl;
  final double rating;
  final String genre;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.genre,
  });
}