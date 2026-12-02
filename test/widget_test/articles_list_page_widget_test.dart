import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:news/models/articles_response_model.dart';
import 'package:news/view/screens/articles_page.dart';
import 'package:news/view/screens/no_internet_screen.dart';
import 'package:news/view/widgets/articles_list_grid_view.dart';
import 'package:news/view/widgets/articles_list_widget.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';

import '../mocks/article_sample_json_data.dart';

class MockArticlesBloc
    extends MockBloc<ArticlesEvent, ArticlesState>
    implements ArticlesBloc {}

class MockInternetConnectionBloc
    extends MockBloc<InternetConnectionEvent, InternetConnectionState>
    implements InternetConnectionBloc {}

void main() {
  late MockArticlesBloc mockArticlesBloc;
  late MockInternetConnectionBloc mockInternetBloc;

  setUp(() {
    mockArticlesBloc = MockArticlesBloc();
    mockInternetBloc = MockInternetConnectionBloc();
  });

  testWidgets('articles list screen test when internet is connected',
          (WidgetTester tester) async {
        // 1. Stub the initial state as connected
        // (Replace InternetConnected() with your actual connected state class)
        when(() => mockInternetBloc.state).thenReturn(InternetConnected());
        whenListen(
          mockInternetBloc,
          Stream<InternetConnectionState>.fromIterable(
              <InternetConnectionState>[InternetConnected()]),
          initialState: InternetConnected(),
        );


      final ArticlesResponseModel response =ArticlesResponseModel.fromJson(
            jsonArticleData
        );

        // 2. Stub ArticlesBloc state as well if ArticlesPage renders from it
        when(() => mockArticlesBloc.state).thenReturn(ArticlesLoaded(
            article: response,


            articleData: response.results));
        tester.view.physicalSize = const Size(390 * 4, 844 * 5);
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
            child: const MaterialApp(home: ArticlesPage()),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(ArticlesListWidget), findsWidgets);
      });



  testWidgets('articles grid view screen test when internet is connected',
          (WidgetTester tester) async {
        // 1. Stub the initial state as connected
        // (Replace InternetConnected() with your actual connected state class)
        when(() => mockInternetBloc.state).thenReturn(InternetConnected());
        whenListen(
          mockInternetBloc,
          Stream<InternetConnectionState>.fromIterable(
              <InternetConnectionState>[InternetConnected()]),
          initialState: InternetConnected(),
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
            child: const MaterialApp(home: ArticlesPage()),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(ArticlesGridWidget), findsWidgets);
      });



  testWidgets('articles list page when internet is not connected',
          (WidgetTester tester) async {
        // 1. Stub the initial state as connected
        // (Replace InternetConnected() with your actual connected state class)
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
            child: const MaterialApp(home: ArticlesPage()),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(NoInternetScreen), findsOneWidget);
      });
}