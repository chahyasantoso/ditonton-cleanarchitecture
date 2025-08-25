import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/search_tv_series.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';

class TVSeriesSearchNotifier extends ChangeNotifier {
  final SearchTVSeries searchTVSeries;

  TVSeriesSearchNotifier({required this.searchTVSeries});

  UiState<List<TVSeries>> _uiState = const UiInitial();
  UiState<List<TVSeries>> get uiState => _uiState;

  List<TVSeries> _searchResult = [];
  List<TVSeries> get searchResult => _searchResult;

  String _message = '';
  String get message => _message;

  Future<void> fetchTVSeriesSearch(String query) async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await searchTVSeries.execute(query);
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
