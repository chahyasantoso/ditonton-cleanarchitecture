import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/tv_series_search_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_series_card_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  static const ROUTE_NAME = '/search';

  final bool isMovie;
  SearchPage({required this.isMovie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isMovie ? 'Search Movies' : 'Search TV Series'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onSubmitted: (query) {
                if (isMovie) {
                  Provider.of<MovieSearchNotifier>(context, listen: false)
                      .fetchMovieSearch(query);
                } else {
                  Provider.of<TVSeriesSearchNotifier>(context, listen: false)
                      .fetchTVSeriesSearch(query);
                }
              },
              decoration: InputDecoration(
                hintText: 'Search title',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
            ),
            SizedBox(height: 16),
            Text(
              'Search Result',
              style: kHeading6,
            ),
            Expanded(
              child: (isMovie)
                  ? Consumer<MovieSearchNotifier>(
                      builder: (context, data, child) {
                        final state = data.uiState;
                        return switch (state) {
                          UiLoading() => Center(
                              child: CircularProgressIndicator(),
                            ),
                          UiLoaded<List<Movie>>(data: final result) =>
                            ListView.builder(
                              padding: const EdgeInsets.all(8),
                              itemBuilder: (context, index) {
                                final movie = result[index];
                                return MovieCard(movie);
                              },
                              itemCount: result.length,
                            ),
                          UiError(message: final message) =>
                            Center(child: Text(message)),
                          _ => const SizedBox.shrink(),
                        };
                      },
                    )
                  : Consumer<TVSeriesSearchNotifier>(
                      builder: (context, data, child) {
                        final state = data.uiState;
                        return switch (state) {
                          UiLoading() => const Center(
                              child: CircularProgressIndicator(),
                            ),
                          UiLoaded<List<TVSeries>>(data: final result) =>
                            ListView.builder(
                              padding: const EdgeInsets.all(8),
                              itemCount: result.length,
                              itemBuilder: (context, index) {
                                final tvSeries = result[index];
                                return TVSeriesCard(tvSeries);
                              },
                            ),
                          UiError(message: final message) =>
                            Center(child: Text(message)),
                          _ => SizedBox.shrink(),
                        };
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
