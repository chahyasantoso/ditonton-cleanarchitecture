import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class GetNowPlayingMovies {
  final MovieRepository repository;

  GetNowPlayingMovies(this.repository);

  Future<Result<List<Movie>>> execute() {
    return repository.getNowPlayingMovies();
  }
}
