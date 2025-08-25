import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetMovieDetail {
  final MovieRepository repository;

  GetMovieDetail(this.repository);

  Future<Result<MovieDetail>> execute(int id) {
    return repository.getMovieDetail(id);
  }
}
