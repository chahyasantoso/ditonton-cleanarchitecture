import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';

class SaveWatchlist {
  final MovieRepository repository;

  SaveWatchlist(this.repository);

  Future<Result<String>> execute(MovieDetail movie) {
    return repository.saveWatchlist(movie);
  }
}
