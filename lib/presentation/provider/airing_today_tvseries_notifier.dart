import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_airing_today_tvseries.dart';
import 'package:ditonton/common/result.dart';
import 'package:flutter/foundation.dart';

class AiringTodayTVSeriesNotifier extends ChangeNotifier {
  final GetAiringTodayTVSeries getAiringTodayTVSeries;

  AiringTodayTVSeriesNotifier(this.getAiringTodayTVSeries);

  UiState<List<TVSeries>> _uiState = const UiInitial();
  UiState<List<TVSeries>> get uiState => _uiState;

  List<TVSeries> _tvSeries = [];
  List<TVSeries> get tvSeries => _tvSeries;

  String _message = '';
  String get message => _message;

  Future<void> fetchAiringTodayTVSeries() async {
    _uiState = const UiLoading();
    notifyListeners();

    final result = await getAiringTodayTVSeries.execute();

    switch (result) {
      case FailureResult(failure: final failure):
        _message = failure.message;
        _uiState = UiError(failure.message);
        notifyListeners();
      case SuccessResult(data: final tvSeriesData):
        _tvSeries = tvSeriesData;
        _uiState = UiLoaded(tvSeriesData);
        notifyListeners();
    }
  }
}
