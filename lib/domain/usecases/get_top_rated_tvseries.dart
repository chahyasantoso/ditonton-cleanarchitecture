import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetTopRatedTVSeries {
  final MovieRepository repository;

  GetTopRatedTVSeries(this.repository);

  Future<Result<List<TVSeries>>> execute() {
    return repository.getTopRatedTVSeries();
  }
}
