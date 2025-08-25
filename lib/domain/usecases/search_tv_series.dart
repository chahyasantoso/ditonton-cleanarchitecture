import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class SearchTVSeries {
  final MovieRepository repository;

  SearchTVSeries(this.repository);

  Future<Result<List<TVSeries>>> execute(String query) {
    return repository.searchTVSeries(query);
  }
}
