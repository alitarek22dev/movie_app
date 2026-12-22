/// Genre as the movies API understands it (a display name, no numeric ids).
class GenreModel {
  final int id;
  final String name;

  const GenreModel({
    required this.id,
    required this.name,
  });
}

/// The API has no genre endpoint, so the list is kept locally.
class MovieGenres {
  MovieGenres._();

  static const List<GenreModel> all = [
    GenreModel(id: 1, name: 'Action'),
    GenreModel(id: 2, name: 'Adventure'),
    GenreModel(id: 3, name: 'Animation'),
    GenreModel(id: 4, name: 'Biography'),
    GenreModel(id: 5, name: 'Comedy'),
    GenreModel(id: 6, name: 'Crime'),
    GenreModel(id: 7, name: 'Documentary'),
    GenreModel(id: 8, name: 'Drama'),
    GenreModel(id: 9, name: 'Family'),
    GenreModel(id: 10, name: 'Fantasy'),
    GenreModel(id: 11, name: 'History'),
    GenreModel(id: 12, name: 'Horror'),
    GenreModel(id: 13, name: 'Music'),
    GenreModel(id: 14, name: 'Mystery'),
    GenreModel(id: 15, name: 'Romance'),
    GenreModel(id: 16, name: 'Sci-Fi'),
    GenreModel(id: 17, name: 'Sport'),
    GenreModel(id: 18, name: 'Thriller'),
    GenreModel(id: 19, name: 'War'),
    GenreModel(id: 20, name: 'Western'),
  ];
}
