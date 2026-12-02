import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/models/articles_response_model.dart';
import 'package:news/services/articles_repository.dart';

part 'articles_event.dart';
part 'articles_state.dart';


/// articles bloc class to handle thee fetching and display of the articles
/// in a smooth manner
class ArticlesBloc extends Bloc<ArticlesEvent, ArticlesState> {
  /// constructor for the article bloc class
  ArticlesBloc({required this.articlesRepository}) : super(ArticlesInitial()) {


    /// A list to store the loaded articles.
    /// A list of [ArticlesModel] representing all articles.
    ///
    /// This list is populated when articles are successfully loaded from the
    /// JSON file. It is used for filtering when a search query is entered.
    List<ArticlesModel> articles = <ArticlesModel>[];


    /// get articles event
    /// that loads initial list of articles from
    /// api
    on<GetArticlesEvent>((GetArticlesEvent event,
        Emitter<ArticlesState> emit)async {

      emit(ArticlesLoading());

      try {
        /// call api - get data
        final dynamic response = await articlesRepository.getArticles();
        if (response is ArticlesResponseModel) {
          articles = response.results;

          /// emit article loaded state post data fetch
          emit(ArticlesLoaded(article: response,
              articleData: response.results));
        } else if (response == false) {
          /// in case of any status code errors
          emit(ArticlesStatusError());
        } else if (response is String) {


          /// handle error in articles fetch
          emit(ArticlesError(message: response));
        }
      }on Exception catch(e){

        emit(ArticlesError(message: e.toString()));
      }


     });

    /// get articles event
    /// that loads list of articles from
    /// api on passing the next or previous api
    on<GetPrevNextArticlesEvent>((GetPrevNextArticlesEvent event,
        Emitter<ArticlesState> emit) async{


      /// call api - get data
      final dynamic response = await articlesRepository.getArticles(
        url:event.url
      );

      if(response is ArticlesResponseModel){
        response.results.forEach(
          articles.add);

/// emit article loaded state post data fetch
        emit(ArticlesLoaded(
            article: response,
            articleData: articles));
      }else if(response ==  false){
        /// in case of any status code errors
        emit(ArticlesStatusError());
      }else if(response is String){
        /// handle error in articles fetch
        emit(ArticlesError(message: response));
      }


    });


    /// on search of articles
    /// filters based on a title or summary
    on<SearchArticles>((SearchArticles event, Emitter<ArticlesState> emit) {


      final String query = event.searchText.toLowerCase();
      try {
        final List<ArticlesModel> filteredArticles =
     articles.where((ArticlesModel article) {
      return article.title.toLowerCase().contains(query) ||
       article.summary.toLowerCase().contains(query);
      }).toList();

      if (filteredArticles.isEmpty) {
      /// If no Articles match, you might want to emit ArticlesError
      emit(ArticlesLoaded(article:event.articleResponseData,
          articleData: <ArticlesModel>[]));
      } else {
      /// If Articles are found, emit ArticlesLoaded
      emit(ArticlesLoaded(article:event.articleResponseData,
          articleData:  filteredArticles));
      }
      } on Exception catch (_) {
      /// Handle any other errors and emit ArticlesError
      emit(ArticlesError(message: 'Error occurred while searching Articles'));
      }
    });
  }

  /// repo link
  final ArticlesRepository articlesRepository;



}
