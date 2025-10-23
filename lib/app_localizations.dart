import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:intl/intl.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'movieCatalog': 'Movie Catalog',
      'searchMovies': 'Search movies...',
      'searchHint': 'Enter movie title to search',
      'noMoviesFound': 'No movies found',
      'movieDetails': 'Movie Details',
      'genre': 'Genre',
      'releaseDate': 'Release Date',
      'runtime': 'Runtime',
      'director': 'Director',
      'actors': 'Actors',
      'plot': 'Plot',
      'errorOccurred': 'Error Occurred',
      'retry': 'Retry',
      'movieNotFound': 'Movie not found',
    },
    'ru': {
      'movieCatalog': 'Каталог фильмов',
      'searchMovies': 'Поиск фильмов...',
      'searchHint': 'Введите название фильма для поиска',
      'noMoviesFound': 'Фильмы не найдены',
      'movieDetails': 'Детали фильма',
      'genre': 'Жанр',
      'releaseDate': 'Дата выхода',
      'runtime': 'Продолжительность',
      'director': 'Режиссер',
      'actors': 'Актеры',
      'plot': 'Сюжет',
      'errorOccurred': 'Произошла ошибка',
      'retry': 'Повторить',
      'movieNotFound': 'Фильм не найден',
    },
  };

  String get movieCatalog {
    return _localizedValues[locale.languageCode]!['movieCatalog']!;
  }

  String get searchMovies {
    return _localizedValues[locale.languageCode]!['searchMovies']!;
  }

  String get searchHint {
    return _localizedValues[locale.languageCode]!['searchHint']!;
  }

  String get noMoviesFound {
    return _localizedValues[locale.languageCode]!['noMoviesFound']!;
  }

  String get movieDetails {
    return _localizedValues[locale.languageCode]!['movieDetails']!;
  }

  String get genre {
    return _localizedValues[locale.languageCode]!['genre']!;
  }

  String get releaseDate {
    return _localizedValues[locale.languageCode]!['releaseDate']!;
  }

  String get runtime {
    return _localizedValues[locale.languageCode]!['runtime']!;
  }

  String get director {
    return _localizedValues[locale.languageCode]!['director']!;
  }

  String get actors {
    return _localizedValues[locale.languageCode]!['actors']!;
  }

  String get plot {
    return _localizedValues[locale.languageCode]!['plot']!;
  }

  String get errorOccurred {
    return _localizedValues[locale.languageCode]!['errorOccurred']!;
  }

  String get retry {
    return _localizedValues[locale.languageCode]!['retry']!;
  }

  String get movieNotFound {
    return _localizedValues[locale.languageCode]!['movieNotFound']!;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ru'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}