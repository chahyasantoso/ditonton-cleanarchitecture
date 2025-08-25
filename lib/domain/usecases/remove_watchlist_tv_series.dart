import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class RemoveWatchlistTVSeries {
  final MovieRepository repository;

  RemoveWatchlistTVSeries(this.repository);

  Future<Result<String>> execute(TVSeriesDetail tvSeriesDetail) {
    return repository.removeWatchlistTVSeries(tvSeriesDetail);
  }
}
