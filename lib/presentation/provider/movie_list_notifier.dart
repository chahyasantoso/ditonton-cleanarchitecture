import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/material.dart';

class MovieListNotifier extends ChangeNotifier {
  var _nowPlayingMovies = <Movie>[];
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;

  UiState<List<Movie>> _nowPlayingUiState = const UiInitial();
  UiState<List<Movie>> get nowPlayingUiState => _nowPlayingUiState;

  var _popularMovies = <Movie>[];
  List<Movie> get popularMovies => _popularMovies;

  UiState<List<Movie>> _popularUiState = const UiInitial();
  UiState<List<Movie>> get popularUiState => _popularUiState;

  var _topRatedMovies = <Movie>[];
  List<Movie> get topRatedMovies => _topRatedMovies;

  UiState<List<Movie>> _topRatedUiState = const UiInitial();
  UiState<List<Movie>> get topRatedUiState => _topRatedUiState;

  String _message = '';
  String get message => _message;

  MovieListNotifier({
    required this.getNowPlayingMovies,
    required this.getPopularMovies,
    required this.getTopRatedMovies,
  });

  final GetNowPlayingMovies getNowPlayingMovies;
  final GetPopularMovies getPopularMovies;
  final GetTopRatedMovies getTopRatedMovies;

  Future<void> fetchNowPlayingMovies() async {
    _nowPlayingUiState = const UiLoading();
    notifyListeners();

    final result = await getNowPlayingMovies.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _nowPlayingUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final moviesData):
        _nowPlayingMovies = moviesData;
        _nowPlayingUiState = UiLoaded(moviesData);
        notifyListeners();
    }
  }

  Future<void> fetchPopularMovies() async {
    _popularUiState = const UiLoading();
    notifyListeners();

    final result = await getPopularMovies.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _popularUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final moviesData):
        _popularMovies = moviesData;
        _popularUiState = UiLoaded(moviesData);
        notifyListeners();
    }
  }

  Future<void> fetchTopRatedMovies() async {
    _topRatedUiState = const UiLoading();
    notifyListeners();

    final result = await getTopRatedMovies.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _topRatedUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final moviesData):
        _topRatedMovies = moviesData;
        _topRatedUiState = UiLoaded(moviesData);
        notifyListeners();
    }
  }
}
