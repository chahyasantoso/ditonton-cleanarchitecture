import 'package:equatable/equatable.dart';

class TVSeries extends Equatable {
  TVSeries({
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.voteAverage,
    required this.voteCount,
    this.isMovie = 0,
  });

  TVSeries.watchlist({
    required this.id,
    required this.overview,
    required this.posterPath,
    required this.title,
    required this.isMovie,
    this.backdropPath,
    this.genreIds,
    this.originalTitle,
    this.popularity,
    this.releaseDate,
    this.voteAverage,
    this.voteCount,
  });

  final String? backdropPath;
  final List<int>? genreIds;
  final int id;
  final String? originalTitle;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final double? voteAverage;
  final int? voteCount;
  final int? isMovie;

  @override
  List<Object?> get props => [
        backdropPath,
        genreIds,
        id,
        originalTitle,
        overview,
        popularity,
        posterPath,
        releaseDate,
        title,
        voteAverage,
        voteCount,
        isMovie
      ];
}
