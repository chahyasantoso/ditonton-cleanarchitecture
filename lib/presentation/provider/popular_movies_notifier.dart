import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:flutter/foundation.dart';

class PopularMoviesNotifier extends ChangeNotifier {
  final GetPopularMovies getPopularMovies;

  PopularMoviesNotifier(this.getPopularMovies);

  UiState<List<Movie>> _uiState = const UiInitial();
  UiState<List<Movie>> get uiState => _uiState;

  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  String _message = '';
  String get message => _message;

  Future<void> fetchPopularMovies() async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await getPopularMovies.execute();

    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _uiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final moviesData):
        _movies = moviesData;
        _uiState = UiLoaded(moviesData);
        notifyListeners();
    }
  }
}
