import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie_model.dart';

class MovieRepository {
  static const String _baseUrl = 'https://www.omdbapi.com';
  static const String _apiKey = 'b9da4c56'; // Замените на ваш API ключ

  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/?apikey=$_apiKey&s=$query&page=$page'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      if (data['Response'] == 'True') {
        final List<dynamic> results = data['Search'];
        return results.map((json) => Movie.fromSearchJson(json)).toList();
      } else {
        throw Exception(data['Error'] ?? 'Movies not found');
      }
    } else {
      throw Exception('Failed to load movies: ${response.statusCode}');
    }
  }

  Future<Movie> getMovieDetail(String id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/?apikey=$_apiKey&i=$id'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      if (data['Response'] == 'True') {
        return Movie.fromJson(data);
      } else {
        throw Exception(data['Error'] ?? 'Movie not found');
      }
    } else {
      throw Exception('Failed to load movie details: ${response.statusCode}');
    }
  }
}