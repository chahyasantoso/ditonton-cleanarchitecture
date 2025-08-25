import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetAiringTodayTVSeries {
  final MovieRepository repository;

  GetAiringTodayTVSeries(this.repository);

  Future<Result<List<TVSeries>>> execute() {
    return repository.getAiringTodayTVSeries();
  }
}
