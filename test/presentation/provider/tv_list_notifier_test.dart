import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_airing_today_tvseries.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_popular_tvseries.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tvseries.dart';
import 'package:ditonton/common/ui_state.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'airing_today_tvseries_notifier_test.mocks.dart';
import 'popular_tvseries_notifier_test.mocks.dart';
import 'top_rated_tvseries_notifier_test.mocks.dart';

@GenerateMocks([GetAiringTodayTVSeries, GetPopularTVSeries, GetTopRatedTVSeries])
void main() {
  late TVListNotifier provider;
  late MockGetAiringTodayTVSeries mockGetAiringTodayTVSeries;
  late MockGetPopularTVSeries mockGetPopularTVSeries;
  late MockGetTopRatedTVSeries mockGetTopRatedTVSeries;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockGetAiringTodayTVSeries = MockGetAiringTodayTVSeries();
    mockGetPopularTVSeries = MockGetPopularTVSeries();
    mockGetTopRatedTVSeries = MockGetTopRatedTVSeries();
    provider = TVListNotifier(
      getAiringTodayTVSeries: mockGetAiringTodayTVSeries,
      getPopularTVSeries: mockGetPopularTVSeries,
      getTopRatedTVSeries: mockGetTopRatedTVSeries,
    )..addListener(() {
      listenerCallCount += 1;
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

  group('Airing Today TVSeries', () {
    test('initialState should be Empty', () {
      expect(provider.airingTodayUiState, isA<UiInitial<List<TVSeries>>>());
    });

    test('should get data from the usecase', () async {
      // arrange
      when(mockGetAiringTodayTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      provider.fetchAiringTodayTVSeries();
      // assert
      verify(mockGetAiringTodayTVSeries.execute());
    });

    test('should change state to Loading when usecase is called', () {
      // arrange
      when(mockGetAiringTodayTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      provider.fetchAiringTodayTVSeries();
      // assert
      expect(provider.airingTodayUiState, isA<UiLoading<List<TVSeries>>>());
    });

    test('should change TVSeries when data is gotten successfully', () async {
      // arrange
      when(mockGetAiringTodayTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      await provider.fetchAiringTodayTVSeries();
      // assert
      expect(provider.airingTodayUiState, isA<UiLoaded<List<TVSeries>>>());
      expect(provider.airingTodayTVSeries, tTVSeriesList);
      expect(listenerCallCount, 2);
    });

    test('should return error when data is unsuccessful', () async {
      // arrange
      when(mockGetAiringTodayTVSeries.execute())
          .thenAnswer((_) async => FailureResult(ServerFailure('Server Failure')));
      // act
      await provider.fetchAiringTodayTVSeries();
      // assert
      expect(provider.airingTodayUiState, isA<UiError<List<TVSeries>>>());
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });

  group('popular TVSeries', () {
    test('should change state to loading when usecase is called', () async {
      // arrange
      when(mockGetPopularTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      provider.fetchPopularTVSeries();
      // assert
      expect(provider.popularUiState, isA<UiLoading<List<TVSeries>>>());
    });

    test('should change TVSeries data when data is gotten successfully',
        () async {
      // arrange
      when(mockGetPopularTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      await provider.fetchPopularTVSeries();
      // assert
      expect(provider.popularUiState, isA<UiLoaded<List<TVSeries>>>());
      expect(provider.popularTVSeries, tTVSeriesList);
      expect(listenerCallCount, 2);
    });

    test('should return error when data is unsuccessful', () async {
      // arrange
      when(mockGetPopularTVSeries.execute())
          .thenAnswer((_) async => FailureResult(ServerFailure('Server Failure')));
      // act
      await provider.fetchPopularTVSeries();
      // assert
      expect(provider.popularUiState, isA<UiError<List<TVSeries>>>());
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });

  group('top rated TVSeries', () {
    test('should change state to loading when usecase is called', () async {
      // arrange
      when(mockGetTopRatedTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      provider.fetchTopRatedTVSeries();
      // assert
      expect(provider.topRatedUiState, isA<UiLoading<List<TVSeries>>>());
    });

    test('should change TVSeries data when data is gotten successfully',
        () async {
      // arrange
      when(mockGetTopRatedTVSeries.execute())
          .thenAnswer((_) async => SuccessResult(tTVSeriesList));
      // act
      await provider.fetchTopRatedTVSeries();
      // assert
      expect(provider.topRatedUiState, isA<UiLoaded<List<TVSeries>>>());
      expect(provider.topRatedTVSeries, tTVSeriesList);
      expect(listenerCallCount, 2);
    });

    test('should return error when data is unsuccessful', () async {
      // arrange
      when(mockGetTopRatedTVSeries.execute())
          .thenAnswer((_) async => FailureResult(ServerFailure('Server Failure')));
      // act
      await provider.fetchTopRatedTVSeries();
      // assert
      expect(provider.topRatedUiState, isA<UiError<List<TVSeries>>>());
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });
}
