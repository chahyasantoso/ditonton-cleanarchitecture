import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MovieDetailNotifier extends ChangeNotifier {
  static const watchlistAddSuccessMessage = 'Added to Watchlist';
  static const watchlistRemoveSuccessMessage = 'Removed from Watchlist';

  final GetMovieDetail getMovieDetail;
  final GetMovieRecommendations getMovieRecommendations;
  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  MovieDetailNotifier({
    required this.getMovieDetail,
    required this.getMovieRecommendations,
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  });

  late MovieDetail _movie;
  MovieDetail get movie => _movie;

  UiState<MovieDetail> _movieUiState = const UiInitial();
  UiState<MovieDetail> get movieUiState => _movieUiState;

  List<Movie> _movieRecommendations = [];
  List<Movie> get movieRecommendations => _movieRecommendations;

  UiState<List<Movie>> _recommendationUiState = const UiInitial();
  UiState<List<Movie>> get recommendationUiState => _recommendationUiState;

  String _message = '';
  String get message => _message;

  bool _isAddedtoWatchlist = false;
  bool get isAddedToWatchlist => _isAddedtoWatchlist;

  Future<void> fetchMovieDetail(int id) async {
    _movieUiState = const UiLoading();
    notifyListeners();
    final detailResult = await getMovieDetail.execute(id);
    final recommendationResult = await getMovieRecommendations.execute(id);

    switch (detailResult) {
      case FailureResult(failure: final failure):
        _movieUiState = UiError(failure.message);
        _message = failure.message;
        notifyListeners();
      case SuccessResult(data: final movie):
        _recommendationUiState = const UiLoading();
        _movie = movie;
        notifyListeners();

        switch (recommendationResult) {
          case FailureResult(failure: final failure):
            _recommendationUiState = UiError(failure.message);
            _message = failure.message;
          case SuccessResult(data: final movies):
            _recommendationUiState = UiLoaded(movies);
            _movieRecommendations = movies;
        }

        _movieUiState = UiLoaded(movie);
        notifyListeners();
    }
  }

  String _watchlistMessage = '';
  String get watchlistMessage => _watchlistMessage;

  Future<void> addWatchlist(MovieDetail movie) async {
    final result = await saveWatchlist.execute(movie);

    switch (result) {
      case FailureResult(failure: final failure):
        _watchlistMessage = failure.message;
      case SuccessResult(data: final successMessage):
        _watchlistMessage = successMessage;
    }

    await loadWatchlistStatus(movie.id);
  }

  Future<void> removeFromWatchlist(MovieDetail movie) async {
    final result = await removeWatchlist.execute(movie);

    switch (result) {
      case FailureResult(failure: final failure):
        _watchlistMessage = failure.message;
      case SuccessResult(data: final successMessage):
        _watchlistMessage = successMessage;
    }

    await loadWatchlistStatus(movie.id);
  }

  Future<void> loadWatchlistStatus(int id) async {
    final result = await getWatchListStatus.execute(id);
    _isAddedtoWatchlist = result;
    notifyListeners();
  }
}
