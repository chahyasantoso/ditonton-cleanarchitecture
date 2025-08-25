import 'package:ditonton/common/result.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/usecases/get_popular_tvseries.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';

void main() {
  late GetPopularTVSeries usecase;
  late MockMovieRepository mockMovieRpository;

  setUp(() {
    mockMovieRpository = MockMovieRepository();
    usecase = GetPopularTVSeries(mockMovieRpository);
  });

  final tTVSeries = <TVSeries>[];

  group('GetPopularTVSeries Tests', () {
    group('execute', () {
      test(
          'should get list of tv series from the repository when execute function is called',
              () async {
            // arrange
            when(mockMovieRpository.getPopularTVSeries())
                .thenAnswer((_) async => SuccessResult(tTVSeries));
            // act
            final result = await usecase.execute();
            // assert
            expect(result, isA<SuccessResult<List<TVSeries>>>());
            expect((result as SuccessResult<List<TVSeries>>).data, tTVSeries);
          });
    });
  });
}
