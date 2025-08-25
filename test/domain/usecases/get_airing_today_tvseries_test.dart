import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_airing_today_tvseries.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';

void main() {
  late GetAiringTodayTVSeries usecase;
  late MockMovieRepository mockMovieRepository;

  setUp(() {
    mockMovieRepository = MockMovieRepository();
    usecase = GetAiringTodayTVSeries(mockMovieRepository);
  });

  final tTVSeries = <TVSeries>[];

  test('should get list of tv series from the repository', () async {
    // arrange
    when(mockMovieRepository.getAiringTodayTVSeries())
        .thenAnswer((_) async => SuccessResult(tTVSeries));
    // act
    final result = await usecase.execute();
    // assert
    expect(result, isA<SuccessResult<List<TVSeries>>>());
    expect((result as SuccessResult<List<TVSeries>>).data, tTVSeries);
  });
}
