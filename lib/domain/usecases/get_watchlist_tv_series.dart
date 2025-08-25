import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetWatchlistTVSeries {
  final MovieRepository _repository;

  GetWatchlistTVSeries(this._repository);

  Future<Result<List<TVSeries>>> execute() {
    return _repository.getWatchlistTVSeries();
  }
}
