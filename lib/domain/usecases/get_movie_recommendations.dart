import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetMovieRecommendations {
  final MovieRepository repository;

  GetMovieRecommendations(this.repository);

  Future<Result<List<Movie>>> execute(id) {
    return repository.getMovieRecommendations(id);
  }
}
