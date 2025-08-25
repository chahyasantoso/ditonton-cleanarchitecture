import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_airing_today_tvseries.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/usecases/get_popular_tvseries.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tvseries.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/material.dart';

class TVListNotifier extends ChangeNotifier {
  var _airingTodayTVSeries = <TVSeries>[];
  List<TVSeries> get airingTodayTVSeries => _airingTodayTVSeries;

  UiState<List<TVSeries>> _airingTodayUiState = const UiInitial();
  UiState<List<TVSeries>> get airingTodayUiState => _airingTodayUiState;

  var _popularTVSeries = <TVSeries>[];
  List<TVSeries> get popularTVSeries => _popularTVSeries;

  UiState<List<TVSeries>> _popularUiState = const UiInitial();
  UiState<List<TVSeries>> get popularUiState => _popularUiState;

  var _topRatedTVSeries = <TVSeries>[];
  List<TVSeries> get topRatedTVSeries => _topRatedTVSeries;

  UiState<List<TVSeries>> _topRatedUiState = const UiInitial();
  UiState<List<TVSeries>> get topRatedUiState => _topRatedUiState;

  String _message = '';
  String get message => _message;

  TVListNotifier({
    required this.getAiringTodayTVSeries,
    required this.getPopularTVSeries,
    required this.getTopRatedTVSeries,
  });

  final GetAiringTodayTVSeries getAiringTodayTVSeries;
  final GetPopularTVSeries getPopularTVSeries;
  final GetTopRatedTVSeries getTopRatedTVSeries;

  Future<void> fetchAiringTodayTVSeries() async {
    _airingTodayUiState = const UiLoading();
    notifyListeners();

    final result = await getAiringTodayTVSeries.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _airingTodayUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final tvSeriesData):
        _airingTodayTVSeries = tvSeriesData;
        _airingTodayUiState = UiLoaded(tvSeriesData);
        notifyListeners();
    }
  }

  Future<void> fetchPopularTVSeries() async {
    _popularUiState = const UiLoading();
    notifyListeners();

    final result = await getPopularTVSeries.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _popularUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final tvSeriesData):
        _popularTVSeries = tvSeriesData;
        _popularUiState = UiLoaded(tvSeriesData);
        notifyListeners();
    }
  }

  Future<void> fetchTopRatedTVSeries() async {
    _topRatedUiState = const UiLoading();
    notifyListeners();

    final result = await getTopRatedTVSeries.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _topRatedUiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final tvSeriesData):
        _topRatedTVSeries = tvSeriesData;
        _topRatedUiState = UiLoaded(tvSeriesData);
        notifyListeners();
    }
  }
}
