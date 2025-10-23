import 'package:flutter_test/flutter_test.dart';
import 'package:movie_catalog/movie_repository.dart';
import 'package:movie_catalog/movie_model.dart';

void main() {
  group('MovieRepository', () {
    late MovieRepository repository;

    setUp(() {
      repository = MovieRepository();
    });

    test('Search movies returns list of movies', () async {
      final movies = await repository.searchMovies('avatar');
      expect(movies, isA<List<Movie>>());
    });

    test('Get movie detail returns movie', () async {
      final movie = await repository.getMovieDetail('tt0499549');
      expect(movie, isA<Movie>());
      expect(movie.title, isNotEmpty);
    });
  });
}