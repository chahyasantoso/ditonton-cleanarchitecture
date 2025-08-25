import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class SaveWatchlistTVSeries {
  final MovieRepository repository;

  SaveWatchlistTVSeries(this.repository);

  Future<Result<String>> execute(TVSeriesDetail tvSeriesDetail) {
    return repository.saveWatchlistTVSeries(tvSeriesDetail);
  }
}
