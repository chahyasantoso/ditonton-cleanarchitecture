import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class SearchMovies {
  final MovieRepository repository;

  SearchMovies(this.repository);

  Future<Result<List<Movie>>> execute(String query) {
    return repository.searchMovies(query);
  }
}
