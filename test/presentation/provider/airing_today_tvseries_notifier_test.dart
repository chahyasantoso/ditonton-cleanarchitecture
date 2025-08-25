import 'package:ditonton/common/result.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_airing_today_tvseries.dart';
import 'package:ditonton/presentation/provider/airing_today_tvseries_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'airing_today_tvseries_notifier_test.mocks.dart';

@GenerateMocks([GetAiringTodayTVSeries])
void main() {
  late MockGetAiringTodayTVSeries mockGetAiringTodayTVSeries;
  late AiringTodayTVSeriesNotifier notifier;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockGetAiringTodayTVSeries = MockGetAiringTodayTVSeries();
    notifier = AiringTodayTVSeriesNotifier(mockGetAiringTodayTVSeries)
      ..addListener(() {
        listenerCallCount++;
      });
  });

  final tTVSeries = TVSeries(
    backdropPath: 'backdropPath',
    genreIds: [1, 2, 3],
    id: 1,
    originalTitle: 'originalTitle',
    overview: 'overview',
    popularity: 1,
    posterPath: 'posterPath',
    releaseDate: 'releaseDate',
    title: 'title',
    voteAverage: 1,
    voteCount: 1,
  );

  final tTVSeriesList = <TVSeries>[tTVSeries];

  test('should change state to loading when usecase is called', () async {
    // arrange
    when(mockGetAiringTodayTVSeries.execute())
        .thenAnswer((_) async => SuccessResult(tTVSeriesList));
    // act
    notifier.fetchAiringTodayTVSeries();
    // assert
    expect(notifier.uiState, isA<UiLoading<List<TVSeries>>>());
    expect(listenerCallCount, 1);
  });

  test('should change TVSeries data when data is gotten successfully',
      () async {
    // arrange
    when(mockGetAiringTodayTVSeries.execute())
        .thenAnswer((_) async => SuccessResult(tTVSeriesList));
    // act
    await notifier.fetchAiringTodayTVSeries();
    // assert
    expect(notifier.uiState, isA<UiLoaded<List<TVSeries>>>());
    expect(notifier.tvSeries, tTVSeriesList);
    expect(listenerCallCount, 2);
  });

  test('should return error when data is unsuccessful', () async {
    // arrange
    when(mockGetAiringTodayTVSeries.execute()).thenAnswer(
        (_) async => FailureResult(ServerFailure('Server Failure')));
    // act
    await notifier.fetchAiringTodayTVSeries();
    // assert
    expect(notifier.uiState, isA<UiError<List<TVSeries>>>());
    expect(notifier.message, 'Server Failure');
    expect(listenerCallCount, 2);
  });
}
