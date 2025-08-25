import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/presentation/provider/airing_today_tvseries_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_series_card_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AiringTodayTVSeriesPage extends StatefulWidget {
  static const ROUTE_NAME = '/airing-today-tvseries';

  @override
  _AiringTodayTVSeriesPageState createState() =>
      _AiringTodayTVSeriesPageState();
}

class _AiringTodayTVSeriesPageState extends State<AiringTodayTVSeriesPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<AiringTodayTVSeriesNotifier>(context, listen: false)
            .fetchAiringTodayTVSeries());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Airing Today TV Series'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<AiringTodayTVSeriesNotifier>(
          builder: (context, data, child) {
            final state = data.uiState;
            if (state is UiLoading<List<TVSeries>>) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is UiLoaded<List<TVSeries>>) {
              final list = state.data;
              return ListView.builder(
                itemBuilder: (context, index) {
                  final tvSeries = list[index];
                  return TVSeriesCard(tvSeries);
                },
                itemCount: list.length,
              );
            } else if (state is UiError<List<TVSeries>>) {
              return Center(
                key: Key('error_message'),
                child: Text(state.message),
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
