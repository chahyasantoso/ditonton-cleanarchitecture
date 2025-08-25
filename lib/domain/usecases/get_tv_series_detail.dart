import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetTVSeriesDetail {
  final MovieRepository repository;

  GetTVSeriesDetail(this.repository);

  Future<Result<TVSeriesDetail>> execute(int id) {
    return repository.getTVSeriesDetail(id);
  }
}
