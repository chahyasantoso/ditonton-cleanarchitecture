import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv_series.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';

class WatchlistTVSeriesNotifier extends ChangeNotifier {
  var _watchlistTVSeries = <TVSeries>[];

  List<TVSeries> get watchlistTVSeries =>
      _watchlistTVSeries.where((element) => element.isMovie == 0).toList();

  UiState<List<TVSeries>> _uiState = const UiInitial();
  UiState<List<TVSeries>> get uiState => _uiState;

  String _message = '';

  String get message => _message;

  WatchlistTVSeriesNotifier({required this.getWatchlistTVSeries});

  final GetWatchlistTVSeries getWatchlistTVSeries;

  Future<void> fetchWatchlistTVSeries() async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await getWatchlistTVSeries.execute();
    switch (result) {
      case FailureResult(failure: final failure):
        _uiState = UiError(failure.message);
        _message = failure.message;
        notifyListeners();
      case SuccessResult(data: final tvSeriesData):
        _uiState = UiLoaded(tvSeriesData);
        _watchlistTVSeries = tvSeriesData;
        notifyListeners();
    }
  }
}
