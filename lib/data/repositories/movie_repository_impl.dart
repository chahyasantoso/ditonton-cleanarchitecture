import 'dart:io';

import 'package:ditonton/common/result.dart';
import 'package:ditonton/data/datasources/movie_local_data_source.dart';
import 'package:ditonton/data/datasources/movie_remote_data_source.dart';
import 'package:ditonton/data/models/movie_table.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;
  final MovieLocalDataSource localDataSource;

  MovieRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<List<Movie>>> getNowPlayingMovies() async {
    try {
      final result = await remoteDataSource.getNowPlayingMovies();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<MovieDetail>> getMovieDetail(int id) async {
    try {
      final result = await remoteDataSource.getMovieDetail(id);
      return SuccessResult(result.toEntity());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<Movie>>> getMovieRecommendations(int id) async {
    try {
      final result = await remoteDataSource.getMovieRecommendations(id);
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<Movie>>> getPopularMovies() async {
    try {
      final result = await remoteDataSource.getPopularMovies();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<Movie>>> getTopRatedMovies() async {
    try {
      final result = await remoteDataSource.getTopRatedMovies();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<Movie>>> searchMovies(String query) async {
    try {
      final result = await remoteDataSource.searchMovies(query);
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<String>> saveWatchlist(MovieDetail movie) async {
    try {
      final result =
          await localDataSource.insertWatchlist(MovieTable.fromEntity(movie));
      return SuccessResult(result);
    } on DatabaseException catch (e) {
      return FailureResult(DatabaseFailure(e.message));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Result<String>> removeWatchlist(MovieDetail movie) async {
    try {
      final result =
          await localDataSource.removeWatchlist(MovieTable.fromEntity(movie));
      return SuccessResult(result);
    } on DatabaseException catch (e) {
      return FailureResult(DatabaseFailure(e.message));
    }
  }

  @override
  Future<bool> isAddedToWatchlist(int id) async {
    final result = await localDataSource.getMovieById(id);
    return result != null;
  }

  @override
  Future<Result<List<Movie>>> getWatchlistMovies() async {
    final result = await localDataSource.getWatchlistMovies();
    return SuccessResult(result.map((data) => data.toEntity()).toList());
  }

  @override
  Future<Result<List<TVSeries>>> getAiringTodayTVSeries() async {
    try {
      final result = await remoteDataSource.getAiringTodayTVSeries();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<TVSeries>>> getPopularTVSeries() async {
    try {
      final result = await remoteDataSource.getPopularTVSeries();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<TVSeries>>> getTopRatedTVSeries() async {
    try {
      final result = await remoteDataSource.getTopRatedTVSeries();
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<TVSeriesDetail>> getTVSeriesDetail(int id) async {
    try {
      final result = await remoteDataSource.getTVSeriesDetail(id);
      return SuccessResult(result.toEntity());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<TVSeries>>> getTVSeriesRecommendations(int id) async {
    try {
      final result = await remoteDataSource.getTVSeriesRecommendations(id);
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<TVSeries>>> searchTVSeries(String query) async {
    try {
      final result = await remoteDataSource.searchTVSeries(query);
      return SuccessResult(result.map((model) => model.toEntity()).toList());
    } on ServerException {
      return FailureResult(ServerFailure(''));
    } on SocketException {
      return FailureResult(ConnectionFailure('Failed to connect to the network'));
    }
  }

  @override
  Future<Result<List<TVSeries>>> getWatchlistTVSeries() async {
    final result = await localDataSource.getWatchlistMovies();
    return SuccessResult(result.map((data) => data.toTVEntity()).toList());
  }

  @override
  Future<Result<String>> removeWatchlistTVSeries(
      TVSeriesDetail tvSeriesDetail) async {
    try {
      final result = await localDataSource
          .removeWatchlist(MovieTable.fromTVEntity(tvSeriesDetail));
      return SuccessResult(result);
    } on DatabaseException catch (e) {
      return FailureResult(DatabaseFailure(e.message));
    }
  }

  @override
  Future<Result<String>> saveWatchlistTVSeries(TVSeriesDetail tvSeriesDetail) async {
    try {
      final result =
      await localDataSource.insertWatchlist(MovieTable.fromTVEntity(tvSeriesDetail));
      return SuccessResult(result);
    } on DatabaseException catch (e) {
      return FailureResult(DatabaseFailure(e.message));
    } catch (e) {
      rethrow;
    }
  }
}
