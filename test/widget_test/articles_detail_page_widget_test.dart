
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/models/articles_response_model.dart';
import 'package:news/view/screens/article_detail_page.dart';
import 'package:news/view/screens/no_internet_screen.dart';
import 'package:news/view/widgets/article_detail_widget.dart';
import 'package:news/view/widgets/pagination_helper.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';

import '../mocks/article_mocks.dart';
import '../mocks/article_sample_json_data.dart';

void main() {
  late MockArticlesBloc mockArticlesBloc;
  late MockInternetConnectionBloc mockInternetBloc;

  setUp(() {
    mockArticlesBloc = MockArticlesBloc();
    mockInternetBloc = MockInternetConnectionBloc();
  });


  tearDown(()async {
   await  mockArticlesBloc.close();
   await  mockInternetBloc.close();
  });

  Widget createWidget() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ArticlesBloc>.value(
          value: mockArticlesBloc,
        ),
        BlocProvider<InternetConnectionBloc>.value(
          value: mockInternetBloc,
        ),
      ],
      child: const MaterialApp(
        home: ArticleDetailPage(
          id: 1,
          index: 0,
        ),
      ),
    );
  }

  group('ArticleDetailPage Widget Tests', () {
    final ArticlesResponseModel artResponse = 
    ArticlesResponseModel.fromJson(jsonArticleData);
    testWidgets(
      'Display no articles when article list is empty',
          (WidgetTester tester) async {

        // Arrange
        when(() => mockArticlesBloc.state)
            .thenReturn(
          ArticlesLoaded(
            articleData: <ArticlesModel>[],
            article: artResponse,
          ),
        );

        when(() => mockInternetBloc.state)
            .thenReturn(InternetConnected());

        // Act
        await tester.pumpWidget(createWidget());

        // Assert
        expect(
          find.text('No articles available'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Display article details when articles are loaded',
          (WidgetTester tester) async {

        // Arrange
        when(() => mockArticlesBloc.state)
            .thenReturn(
          ArticlesLoaded(
            articleData: artResponse.results,
            article: artResponse,
          ),
        );

        when(() => mockInternetBloc.state)
            .thenReturn(InternetConnected());

        // Act
        await tester.pumpWidget(createWidget());

        // Assert
        expect(
          find.byType(ArticleDetailContent),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Navigate to next article',
          (WidgetTester tester) async {

        // Arrange
        when(() => mockArticlesBloc.state)
            .thenReturn(
          ArticlesLoaded(
            articleData: artResponse.results,
            article: artResponse,
          ),
        );

        when(() => mockInternetBloc.state)
            .thenReturn(InternetConnected());

        await tester.pumpWidget(createWidget());

        // Act
        await tester.drag(
          find.byType(PageView),
          const Offset(-400, 0),
        );

        await tester.pumpAndSettle();

        // Assert
        expect(
          find.byType(ArticleDetailContent),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Navigate to previous article',
          (WidgetTester tester) async {

        // Arrange
        when(() => mockArticlesBloc.state)
            .thenReturn(
          ArticlesLoaded(
            articleData: artResponse.results,
            article: artResponse,
          ),
        );

        when(() => mockInternetBloc.state)
            .thenReturn(InternetConnected());

        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<ArticlesBloc>.value(
                value: mockArticlesBloc,
              ),
              BlocProvider<InternetConnectionBloc>.value(
                value: mockInternetBloc,
              ),
            ],
            child: const MaterialApp(
              home: ArticleDetailPage(
                id: 2,
                index: 1,
              ),
            ),
          ),
        );

        // Act
        await tester.drag(
          find.byType(PageView),
          const Offset(400, 0),
        );

        await tester.pumpAndSettle();

        // Assert
        expect(
          find.byType(ArticleDetailContent),
          findsOneWidget,
        );
      },
    );


    testWidgets(
      'Display no pagination tail page',
          (WidgetTester tester) async {

        // Arrange
        when(() => mockArticlesBloc.state)
            .thenReturn(
          ArticlesLoaded(
            articleData: artResponse.results,
            article: artResponse,
          ),
        );

        when(() => mockInternetBloc.state)
            .thenReturn(InternetConnected());

        // Act
        await tester.pumpWidget(createWidget());

        await tester.drag(
          find.byType(PageView),
          const Offset(-1000, 0),
        );

        await tester.pumpAndSettle();

        // Assert
        expect(
          find.byType(PaginationTailPage),
          findsNothing,
        );
      },
    );
    testWidgets('articles list page when internet is not connected',
            (WidgetTester tester) async {
          // 1. Stub the initial state as connected
          // (Replace InternetConnected() with
              // your actual connected state class)
          when(() => mockInternetBloc.state).thenReturn(InternetDisconnected());
          whenListen(
            mockInternetBloc,
            Stream<InternetConnectionState>.fromIterable(
                <InternetConnectionState>[InternetDisconnected()]),
            initialState: InternetDisconnected(),
          );


          final ArticlesResponseModel response =ArticlesResponseModel.fromJson(
              jsonArticleData
          );

          // 2. Stub ArticlesBloc state as well if ArticlesPage renders from it
          when(() => mockArticlesBloc.state).thenReturn(ArticlesLoaded(
              article: response,


              articleData: response.results));
          tester.view.physicalSize = const Size(3900, 8440);
          // 390x844 logical @ 3x DPR
          tester.view.devicePixelRatio = 3.0;

          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });
          await tester.pumpWidget(
            MultiBlocProvider(
              providers: [
                BlocProvider<ArticlesBloc>.value(
                    value: mockArticlesBloc),
                BlocProvider<InternetConnectionBloc>.value(
                    value: mockInternetBloc),
              ],
              child: MaterialApp(home: ArticleDetailPage(
                id: response.results.first.id,
                index: 1,)),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.byType(NoInternetScreen), findsOneWidget);
        });

  });
}
