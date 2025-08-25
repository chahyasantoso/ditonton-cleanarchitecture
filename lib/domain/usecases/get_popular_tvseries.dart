import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetPopularTVSeries {
  final MovieRepository repository;

  GetPopularTVSeries(this.repository);

  Future<Result<List<TVSeries>>> execute() {
    return repository.getPopularTVSeries();
  }
}
