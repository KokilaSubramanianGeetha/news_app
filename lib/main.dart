import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/services/articles_repository.dart';
import 'package:news/view/screens/articles_page.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: 'api.env');
  runApp(const NewsApp());
}


/// news app class - main as material app
/// is defined here
///
/// this is the start class of the application
class NewsApp extends StatelessWidget {


  /// constructor fro th3e news app
  const NewsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [
    BlocProvider<InternetConnectionBloc>(
  create: (_) => InternetConnectionBloc(),
),
    BlocProvider<ArticlesBloc>(
      create: (_) => ArticlesBloc(
        articlesRepository: ArticlesRepository()

      )..add(GetArticlesEvent()),
    ),
  ],
  child: MaterialApp(
    theme: ThemeData.light(),
    darkTheme: ThemeData.dark(),
    themeMode: ThemeMode.system,
      /// home screen which launches on the device
      home: const ArticlesPage(),
    ));
  }
}

