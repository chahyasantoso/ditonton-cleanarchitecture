import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetTVSeriesRecommendations {
  final MovieRepository repository;

  GetTVSeriesRecommendations(this.repository);

  Future<Result<List<TVSeries>>> execute(id) {
    return repository.getTVSeriesRecommendations(id);
  }
}
