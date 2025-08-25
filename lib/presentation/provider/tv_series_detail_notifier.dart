import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/usecases/get_tv_series_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_series_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv_series.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv_series.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class TVSeriesDetailNotifier extends ChangeNotifier {
  static const watchlistAddSuccessMessage = 'Added to Watchlist';
  static const watchlistRemoveSuccessMessage = 'Removed from Watchlist';

  final GetTVSeriesDetail getTVSeriesDetail;
  final GetTVSeriesRecommendations getTVSeriesRecommendations;
  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlistTVSeries saveWatchlist;
  final RemoveWatchlistTVSeries removeWatchlist;

  TVSeriesDetailNotifier({
    required this.getTVSeriesDetail,
    required this.getTVSeriesRecommendations,
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  });

  late TVSeriesDetail _tvSeries;
  TVSeriesDetail get tvSeries => _tvSeries;

  UiState<TVSeriesDetail> _tvSeriesUiState = const UiInitial();
  UiState<TVSeriesDetail> get tvSeriesUiState => _tvSeriesUiState;

  List<TVSeries> _tvSeriesRecommendations = [];
  List<TVSeries> get tvSeriesRecommendations => _tvSeriesRecommendations;

  UiState<List<TVSeries>> _recommendationUiState = const UiInitial();
  UiState<List<TVSeries>> get recommendationUiState => _recommendationUiState;

  String _message = '';
  String get message => _message;

  bool _isAddedtoWatchlist = false;
  bool get isAddedToWatchlist => _isAddedtoWatchlist;

  Future<void> fetchTVSeriesDetail(int id) async {
    _tvSeriesUiState = const UiLoading();
    notifyListeners();
    final detailResult = await getTVSeriesDetail.execute(id);
    final recommendationResult = await getTVSeriesRecommendations.execute(id);

    switch (detailResult) {
      case FailureResult(failure: final failure):
        _tvSeriesUiState = UiError(failure.message);
        _message = failure.message;
        notifyListeners();
      case SuccessResult(data: final tvSeries):
        _recommendationUiState = const UiLoading();
        _tvSeries = tvSeries;
        notifyListeners();

        switch (recommendationResult) {
          case FailureResult(failure: final failure):
            _recommendationUiState = UiError(failure.message);
            _message = failure.message;
          case SuccessResult(data: final tvSeriesRecommendation):
            _recommendationUiState = UiLoaded(tvSeriesRecommendation);
            _tvSeriesRecommendations = tvSeriesRecommendation;
        }

        _tvSeriesUiState = UiLoaded(tvSeries);
        notifyListeners();
    }
  }

  String _watchlistMessage = '';
  String get watchlistMessage => _watchlistMessage;

  Future<void> addWatchlist(TVSeriesDetail tvSeries) async {
    final result = await saveWatchlist.execute(tvSeries);

    switch (result) {
      case FailureResult(failure: final failure):
        _watchlistMessage = failure.message;
      case SuccessResult(data: final successMessage):
        _watchlistMessage = successMessage;
    }

    await loadWatchlistStatus(tvSeries.id);
  }

  Future<void> removeFromWatchlist(TVSeriesDetail tvSeries) async {
    final result = await removeWatchlist.execute(tvSeries);

    switch (result) {
      case FailureResult(failure: final failure):
        _watchlistMessage = failure.message;
      case SuccessResult(data: final successMessage):
        _watchlistMessage = successMessage;
    }

    await loadWatchlistStatus(tvSeries.id);
  }

  Future<void> loadWatchlistStatus(int id) async {
    final result = await getWatchListStatus.execute(id);
    _isAddedtoWatchlist = result;
    notifyListeners();
  }
}
