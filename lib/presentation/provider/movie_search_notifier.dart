import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';

class MovieSearchNotifier extends ChangeNotifier {
  final SearchMovies searchMovies;

  MovieSearchNotifier({required this.searchMovies});

  UiState<List<Movie>> _uiState = const UiInitial();
  UiState<List<Movie>> get uiState => _uiState;

  List<Movie> _searchResult = [];
  List<Movie> get searchResult => _searchResult;

  String _message = '';
  String get message => _message;

  Future<void> fetchMovieSearch(String query) async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await searchMovies.execute(query);
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _uiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final data):
        _searchResult = data;
        _uiState = UiLoaded(data);
        notifyListeners();
    }
  }
}
