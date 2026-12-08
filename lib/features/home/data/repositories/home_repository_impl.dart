import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/movie_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  static const List<MovieModel> _sampleMovies = [
    MovieModel(
      id: '1',
      title: '1917',
      posterUrl: 'https://image.tmdb.org/t/p/w500/iZf0KyrE25z1sage4SYFLCCrMi9.jpg',
      rating: 7.7,
      genre: 'Action',
    ),
    MovieModel(
      id: '2',
      title: 'Captain America',
      posterUrl: 'https://image.tmdb.org/t/p/w500/rAGiXaUfPzY7Interceptor.jpg',
      rating: 7.7,
      genre: 'Action',
    ),
    MovieModel(
      id: '3',
      title: 'The Batman',
      posterUrl: 'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      rating: 7.7,
      genre: 'Action',
    ),
    MovieModel(
      id: '4',
      title: 'Black Widow',
      posterUrl: 'https://image.tmdb.org/t/p/w500/qAZ0pzat24kLdO3o8ejmbLxyOac.jpg',
      rating: 7.3,
      genre: 'Action',
    ),
  ];

  @override
  Future<List<MovieEntity>> getAvailableMovies() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _sampleMovies;
  }

  @override
  Future<List<MovieEntity>> getMoviesByGenre(String genre) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _sampleMovies;
  }
}