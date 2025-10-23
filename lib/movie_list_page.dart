import 'package:flutter/material.dart';
import 'movie_model.dart';
import 'movie_repository.dart';
import 'movie_card.dart';
import 'error_widget.dart';
import 'loading_widget.dart';
import 'movie_detail_page.dart';
import 'app_localizations.dart';

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  final TextEditingController _searchController = TextEditingController();
  final MovieRepository _movieRepository = MovieRepository();
  final List<Movie> _movies = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentPage = 1;
  bool _hasReachedMax = false;
  Timer? _debounceTimer;

  void _searchMovies(String query) {
    if (_debounceTimer != null) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (query.isEmpty) {
        setState(() {
          _movies.clear();
          _hasError = false;
        });
        return;
      }

      _performSearch(query, isNewSearch: true);
    });
  }

  Future<void> _performSearch(String query, {bool isNewSearch = false}) async {
    if (isNewSearch) {
      setState(() {
        _isLoading = true;
        _hasError = false;
        _currentPage = 1;
        _hasReachedMax = false;
        _movies.clear();
      });
    } else {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      final movies = await _movieRepository.searchMovies(
        query, 
        page: _currentPage
      );

      setState(() {
        if (movies.isEmpty) {
          _hasReachedMax = true;
        } else {
          _movies.addAll(movies);
        }
        _isLoading = false;
        _hasError = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  void _loadMoreMovies() {
    if (!_isLoading && !_hasReachedMax && _searchController.text.isNotEmpty) {
      _currentPage++;
      _performSearch(_searchController.text, isNewSearch: false);
    }
  }

  void _retrySearch() {
    if (_searchController.text.isNotEmpty) {
      _performSearch(_searchController.text, isNewSearch: true);
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.movieCatalog),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.searchMovies,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _movies.clear();
                            _hasError = false;
                          });
                        },
                      )
                    : null,
              ),
              onChanged: _searchMovies,
            ),
          ),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading && _movies.isEmpty) {
      return const LoadingWidget();
    }

    if (_hasError && _movies.isEmpty) {
      return CustomErrorWidget(
        message: _errorMessage,
        onRetry: _retrySearch,
      );
    }

    if (_movies.isEmpty && _searchController.text.isNotEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.noMoviesFound,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }

    if (_movies.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.searchHint,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (scrollNotification) {
        if (scrollNotification is ScrollEndNotification &&
            scrollNotification.metrics.pixels ==
                scrollNotification.metrics.maxScrollExtent) {
          _loadMoreMovies();
        }
        return false;
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.7,
        ),
        itemCount: _movies.length + (_hasReachedMax ? 0 : 1),
        itemBuilder: (context, index) {
          if (index >= _movies.length) {
            return const Center(child: CircularProgressIndicator());
          }
          final movie = _movies[index];
          return MovieCard(
            movie: movie,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailPage(movieId: movie.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}