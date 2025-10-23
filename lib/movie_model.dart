class Movie {
  final String id;
  final String title;
  final String year;
  final String? poster;
  final String? type;
  final String? plot;
  final String? genre;
  final String? released;
  final String? imdbRating;
  final String? runtime;
  final String? director;
  final String? actors;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    this.poster,
    this.type,
    this.plot,
    this.genre,
    this.released,
    this.imdbRating,
    this.runtime,
    this.director,
    this.actors,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['imdbID'] ?? '',
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: json['Poster'] != 'N/A' ? json['Poster'] : null,
      type: json['Type'],
      plot: json['Plot'] != 'N/A' ? json['Plot'] : null,
      genre: json['Genre'] != 'N/A' ? json['Genre'] : null,
      released: json['Released'] != 'N/A' ? json['Released'] : null,
      imdbRating: json['imdbRating'] != 'N/A' ? json['imdbRating'] : null,
      runtime: json['Runtime'] != 'N/A' ? json['Runtime'] : null,
      director: json['Director'] != 'N/A' ? json['Director'] : null,
      actors: json['Actors'] != 'N/A' ? json['Actors'] : null,
    );
  }

  factory Movie.fromSearchJson(Map<String, dynamic> json) {
    return Movie(
      id: json['imdbID'] ?? '',
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: json['Poster'] != 'N/A' ? json['Poster'] : null,
      type: json['Type'],
    );
  }
}