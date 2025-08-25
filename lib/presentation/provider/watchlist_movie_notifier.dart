import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';

class WatchlistMovieNotifier extends ChangeNotifier {
  var _watchlistMovies = <Movie>[];

  List<Movie> get watchlistMovies =>
      _watchlistMovies.where((element) => element.isMovie == 1).toList();

  UiState<List<Movie>> _uiState = const UiInitial();
  UiState<List<Movie>> get uiState => _uiState;

  String _message = '';

  String get message => _message;

  WatchlistMovieNotifier({required this.getWatchlistMovies});

  final GetWatchlistMovies getWatchlistMovies;

  Future<void> fetchWatchlistMovies() async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await getWatchlistMovies.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _uiState = UiError(failure.message);
        _message = failure.message;
        notifyListeners();
      case SuccessResult(data: final moviesData):
        _uiState = UiLoaded(moviesData);
        _watchlistMovies = moviesData;
        notifyListeners();
    }
  }
}
