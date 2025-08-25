import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';

abstract class MovieRepository {
  Future<Result<List<Movie>>> getNowPlayingMovies();
  Future<Result<List<Movie>>> getPopularMovies();
  Future<Result<List<Movie>>> getTopRatedMovies();
  Future<Result<MovieDetail>> getMovieDetail(int id);
  Future<Result<List<Movie>>> getMovieRecommendations(int id);
  Future<Result<List<Movie>>> searchMovies(String query);
  Future<Result<String>> saveWatchlist(MovieDetail movie);
  Future<Result<String>> removeWatchlist(MovieDetail movie);
  Future<bool> isAddedToWatchlist(int id);
  Future<Result<List<Movie>>> getWatchlistMovies();

  Future<Result<List<TVSeries>>> getAiringTodayTVSeries();
  Future<Result<List<TVSeries>>> getPopularTVSeries();
  Future<Result<List<TVSeries>>> getTopRatedTVSeries();
  Future<Result<TVSeriesDetail>> getTVSeriesDetail(int id);
  Future<Result<List<TVSeries>>> getTVSeriesRecommendations(int id);
  Future<Result<List<TVSeries>>> searchTVSeries(String query);
  Future<Result<String>> saveWatchlistTVSeries(TVSeriesDetail tvSeriesDetail);
  Future<Result<String>> removeWatchlistTVSeries(TVSeriesDetail tvSeriesDetail);
  Future<Result<List<TVSeries>>> getWatchlistTVSeries();
}
