
import 'package:bloc_test/bloc_test.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';

class MockArticlesBloc
    extends MockBloc<ArticlesEvent, ArticlesState>
    implements ArticlesBloc {

}

class MockInternetConnectionBloc
    extends MockBloc<InternetConnectionEvent, InternetConnectionState>
    implements InternetConnectionBloc {


}
