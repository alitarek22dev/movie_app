import '../../features/home/domain/entities/movie_entity.dart';

/// Lightweight genre model structured to match TMDB `/genre/movie/list`.
class GenreModel {
  final int id;
  final String name;

  const GenreModel({
    required this.id,
    required this.name,
  });
}

/// Lightweight movie model structured to match TMDB movie fields.
class MovieModel {
  final int id;
  final String title;
  final String posterPath;
  final double voteAverage;
  final List<int> genreIds;
  final String overview;
  final List<String> keywords;

  const MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    required this.genreIds,
    this.overview = '',
    this.keywords = const [],
  });
}

/// Dummy catalog used until TMDB API integration is connected.
class DummyMoviesData {
  DummyMoviesData._();

  static const List<GenreModel> genres = [
    GenreModel(id: 28, name: 'Action'),
    GenreModel(id: 12, name: 'Adventure'),
    GenreModel(id: 16, name: 'Animation'),
    GenreModel(id: 36, name: 'Biography'),
    GenreModel(id: 35, name: 'Comedy'),
    GenreModel(id: 80, name: 'Crime'),
    GenreModel(id: 18, name: 'Drama'),
    GenreModel(id: 14, name: 'Fantasy'),
    GenreModel(id: 27, name: 'Horror'),
    GenreModel(id: 878, name: 'Sci-Fi'),
    GenreModel(id: 53, name: 'Thriller'),
  ];

  static const List<MovieModel> movies = [
    MovieModel(
      id: 497698,
      title: 'Black Widow',
      posterPath:
      'https://image.tmdb.org/t/p/w500/qAZ0pzat24kLdO3o8ejmbLxyOac.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 53],
      keywords: ['marvel', 'avengers', 'natasha'],
      overview:
      'Natasha Romanoff confronts the darker parts of her ledger when a dangerous conspiracy arises.',
    ),
    MovieModel(
      id: 1771,
      title: 'Captain America: The First Avenger',
      posterPath:
      'https://image.tmdb.org/t/p/w500/vSNxAJTlD0r02V9sPYpOjqDZXUK.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 878],
      keywords: ['marvel', 'steve rogers'],
      overview:
      'Steve Rogers transforms into the super-soldier Captain America during World War II.',
    ),
    MovieModel(
      id: 475557,
      title: 'Joker',
      posterPath:
      'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
      voteAverage: 7.7,
      genreIds: [28, 80, 18, 53],
      keywords: ['dc', 'gotham', 'arthur fleck'],
      overview:
      'A mentally troubled stand-up comedian embarks on a downward spiral in Gotham City.',
    ),
    MovieModel(
      id: 68721,
      title: 'Iron Man 3',
      posterPath:
      'https://image.tmdb.org/t/p/w500/qhPtAc1TKbMPqNvcdXSOn9Bn7hZ.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 878],
      keywords: ['marvel', 'tony stark'],
      overview:
      'Tony Stark faces an enemy whose reach knows no bounds after his personal world is destroyed.',
    ),
    MovieModel(
      id: 271110,
      title: 'Captain America: Civil War',
      posterPath:
      'https://image.tmdb.org/t/p/w500/rAGiXaUfPzY7CDEyNKUofk3Kw2e.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 878],
      keywords: ['marvel', 'avengers'],
      overview:
      'Political interference in the Avengers\' affairs causes a rift between Captain America and Iron Man.',
    ),
    MovieModel(
      id: 24428,
      title: 'The Avengers',
      posterPath:
      'https://image.tmdb.org/t/p/w500/RYMX2wcKCBAr24UyPD7xwmjaTn.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 878],
      keywords: ['marvel'],
      overview:
      'Earth\'s mightiest heroes must come together to stop Loki and his alien army.',
    ),
    MovieModel(
      id: 284052,
      title: 'Doctor Strange',
      posterPath:
      'https://image.tmdb.org/t/p/w500/uGBVj3bEbCoZbDjjl9wTxcygko1.jpg',
      voteAverage: 7.7,
      genreIds: [28, 12, 14],
      keywords: ['marvel', 'magic'],
      overview:
      'A former neurosurgeon embarks on a journey of healing only to be drawn into the mystic arts.',
    ),
    MovieModel(
      id: 324857,
      title: 'Spider-Man: Into the Spider-Verse',
      posterPath:
      'https://image.tmdb.org/t/p/w500/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg',
      voteAverage: 8.4,
      genreIds: [16, 28, 12, 878],
      keywords: ['marvel', 'miles morales'],
      overview:
      'Teen Miles Morales becomes the Spider-Man of his universe and crosses paths with other Spider-People.',
    ),
    MovieModel(
      id: 508442,
      title: 'Soul',
      posterPath:
      'https://image.tmdb.org/t/p/w500/hm58Jw4Lw8OIeECIq5qyPYhAeRJ.jpg',
      voteAverage: 8.1,
      genreIds: [16, 35, 18, 14],
      keywords: ['pixar', 'music'],
      overview:
      'A middle-school music teacher seeks to reunite his soul and his body after an unexpected accident.',
    ),
    MovieModel(
      id: 872585,
      title: 'Oppenheimer',
      posterPath:
      'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      voteAverage: 8.1,
      genreIds: [36, 18, 53],
      keywords: ['history', 'science'],
      overview:
      'The story of American scientist J. Robert Oppenheimer and his role in developing the atomic bomb.',
    ),
    MovieModel(
      id: 27205,
      title: 'Inception',
      posterPath:
      'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
      voteAverage: 8.4,
      genreIds: [28, 878, 53],
      keywords: ['dreams', 'heist'],
      overview:
      'A thief who steals corporate secrets through dream-sharing technology is given a final job.',
    ),
    MovieModel(
      id: 155,
      title: 'The Dark Knight',
      posterPath:
      'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      voteAverage: 8.5,
      genreIds: [28, 80, 18, 53],
      keywords: ['batman', 'dc', 'joker'],
      overview:
      'Batman faces his greatest psychological and physical test when the Joker wreaks havoc on Gotham.',
    ),
    MovieModel(
      id: 157336,
      title: 'Interstellar',
      posterPath:
      'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      voteAverage: 8.4,
      genreIds: [12, 18, 878],
      keywords: ['space', 'time'],
      overview:
      'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
    ),
    MovieModel(
      id: 419430,
      title: 'Get Out',
      posterPath:
      'https://image.tmdb.org/t/p/w500/tFXcEccSQMf3lfhfXKSU9iRBpa3.jpg',
      voteAverage: 7.6,
      genreIds: [27, 53],
      keywords: ['mystery'],
      overview:
      'A young African-American visits his white girlfriend\'s parents for the weekend.',
    ),
    MovieModel(
      id: 120467,
      title: 'The Grand Budapest Hotel',
      posterPath:
      'https://image.tmdb.org/t/p/w500/eWdyYQreja6JGCzqHWXpWHDrrPo.jpg',
      voteAverage: 8.0,
      genreIds: [35, 18],
      keywords: ['hotel', 'wes anderson'],
      overview:
      'A writer encounters the owner of an aging high-class hotel who tells him of his early years.',
    ),
  ];
}


/// Maps the TMDB-shaped [MovieModel] to the app's domain [MovieEntity].
extension MovieModelMapper on MovieModel {
  MovieEntity toEntity() {
    var genreName = '';

    if (genreIds.isNotEmpty) {
      for (final genre in DummyMoviesData.genres) {
        if (genre.id == genreIds.first) {
          genreName = genre.name;
          break;
        }
      }
    }

    return MovieEntity(
      id: id.toString(),
      title: title,
      posterUrl: posterPath,
      rating: voteAverage,
      genre: genreName,
    );
  }
}
