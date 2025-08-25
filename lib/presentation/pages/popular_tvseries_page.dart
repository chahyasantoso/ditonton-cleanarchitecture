import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/presentation/provider/popular_tvseries_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_series_card_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PopularTVSeriesPage extends StatefulWidget {
  static const ROUTE_NAME = '/popular-tvseries';

  @override
  _PopularTVSeriesPageState createState() => _PopularTVSeriesPageState();
}

class _PopularTVSeriesPageState extends State<PopularTVSeriesPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<PopularTVSeriesNotifier>(context, listen: false)
            .fetchPopularTVSeries());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Popular TV Series'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<PopularTVSeriesNotifier>(
          builder: (context, data, child) {
            final state = data.uiState;
            return switch (state) {
              UiLoading() => Center(
                  child: CircularProgressIndicator(),
                ),
              UiLoaded<List<TVSeries>>(data: final list) => ListView.builder(
                  itemBuilder: (context, index) {
                    final tvSeries = list[index];
                    return TVSeriesCard(tvSeries);
                  },
                  itemCount: list.length,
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
