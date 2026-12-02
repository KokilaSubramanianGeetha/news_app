
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:news/models/articles_response_model.dart';
import 'package:news/services/articles_repository.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';

import '../mocks/article_sample_json_data.dart';

// Mock Repository
class MockArticlesRepository extends Mock
    implements ArticlesRepository {}

void main() {
  late MockArticlesRepository mockRepository;
  late ArticlesResponseModel sampleResponse;

  // Setup before every test
  setUp(() async {
    await dotenv.load(fileName: 'api.env');

    mockRepository = MockArticlesRepository();

    sampleResponse =
        ArticlesResponseModel.fromJson(jsonArticleData);
  });

  group('ArticlesBloc Unit Tests', () {

    // TEST 1: Initial State
    test('initial state should be ArticlesInitial', () {
      final ArticlesBloc bloc = ArticlesBloc(
        articlesRepository: mockRepository,
      );

      expect(bloc.state, isA<ArticlesInitial>());

      bloc.close();
    });

    // TEST 2: Successful API Response
    blocTest<ArticlesBloc, ArticlesState>(
      'emits ArticlesLoading and ArticlesLoaded '
          'when fetching articles succeeds',

      build: () {
        when(() => mockRepository.getArticles())
            .thenAnswer((_) async => sampleResponse);

        return ArticlesBloc(
          articlesRepository: mockRepository,
        );
      },

      act: (ArticlesBloc bloc) {
        bloc.add(GetArticlesEvent());
      },

      expect: () => <TypeMatcher<ArticlesState>>[
        isA<ArticlesLoading>(),
        isA<ArticlesLoaded>(),
      ],

      verify: (_) {
        verify(() => mockRepository.getArticles())
            .called(1);
      },
    );

    // TEST 3: Failed API Response
    blocTest<ArticlesBloc, ArticlesState>(
      'emits ArticlesLoading and ArticlesError '
          'when fetching articles fails',

      build: () {
        when(() => mockRepository.getArticles())
            .thenAnswer((_) async {
          throw Exception('Network failure');
        });

        return ArticlesBloc(
          articlesRepository: mockRepository,
        );
      },

      act: (ArticlesBloc bloc) {
        bloc.add(GetArticlesEvent());
      },

      expect: () => <TypeMatcher<ArticlesState>>[
        isA<ArticlesLoading>(),
        isA<ArticlesError>(),
      ],

      verify: (_) {
        verify(() => mockRepository.getArticles())
            .called(1);
      },
    );
  });
}
