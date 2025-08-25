import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/provider/popular_movies_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PopularMoviesPage extends StatefulWidget {
  static const ROUTE_NAME = '/popular-movie';

  @override
  _PopularMoviesPageState createState() => _PopularMoviesPageState();
}

class _PopularMoviesPageState extends State<PopularMoviesPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<PopularMoviesNotifier>(context, listen: false)
            .fetchPopularMovies());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Popular Movies'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<PopularMoviesNotifier>(
          builder: (context, data, child) {
            final state = data.uiState;
            return switch (state) {
              UiLoading() => Center(
                  child: CircularProgressIndicator(),
                ),
              UiLoaded<List<Movie>>(data: final movies) => ListView.builder(
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(movie);
                  },
                  itemCount: movies.length,
                ),
              UiError(message: final message) => Center(
                  //key: Key('error_message'),
                  child: Text(message),
                ),
              _ => SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }
}
