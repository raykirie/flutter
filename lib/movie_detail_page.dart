import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'movie_model.dart';
import 'movie_repository.dart';
import 'rating_widget.dart';
import 'error_widget.dart';
import 'loading_widget.dart';
import 'app_localizations.dart';

class MovieDetailPage extends StatefulWidget {
  final String movieId;

  const MovieDetailPage({super.key, required this.movieId});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  final MovieRepository _movieRepository = MovieRepository();
  Movie? _movie;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadMovieDetails();
  }

  Future<void> _loadMovieDetails() async {
    try {
      final movie = await _movieRepository.getMovieDetail(widget.movieId);
      setState(() {
        _movie = movie;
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

  void _retry() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    _loadMovieDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.movieDetails),
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const LoadingWidget();
    }

    if (_hasError) {
      return CustomErrorWidget(
        message: _errorMessage,
        onRetry: _retry,
      );
    }

    if (_movie == null) {
      return Center(
        child: Text(AppLocalizations.of(context)!.movieNotFound),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: CachedNetworkImage(
                imageUrl: _movie!.poster ?? 'https://via.placeholder.com/300x450/CCCCCC/666666?text=No+Image',
                width: 200,
                height: 300,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 200,
                  height: 300,
                  color: Colors.grey[300],
                  child: const Icon(Icons.movie, size: 50),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 200,
                  height: 300,
                  color: Colors.grey[300],
                  child: const Icon(Icons.error, size: 50),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            _movie!.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            _movie!.year,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 16),
          if (_movie!.imdbRating != null) ...[
            RatingWidget(rating: _movie!.imdbRating!),
            const SizedBox(height: 16),
          ],
          if (_movie!.genre != null) ...[
            _buildInfoRow(
              AppLocalizations.of(context)!.genre,
              _movie!.genre!,
            ),
          ],
          if (_movie!.released != null) ...[
            _buildInfoRow(
              AppLocalizations.of(context)!.releaseDate,
              _movie!.released!,
            ),
          ],
          if (_movie!.runtime != null) ...[
            _buildInfoRow(
              AppLocalizations.of(context)!.runtime,
              _movie!.runtime!,
            ),
          ],
          if (_movie!.director != null) ...[
            _buildInfoRow(
              AppLocalizations.of(context)!.director,
              _movie!.director!,
            ),
          ],
          if (_movie!.actors != null) ...[
            _buildInfoRow(
              AppLocalizations.of(context)!.actors,
              _movie!.actors!,
            ),
          ],
          if (_movie!.plot != null) ...[
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.plot,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              _movie!.plot!,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}