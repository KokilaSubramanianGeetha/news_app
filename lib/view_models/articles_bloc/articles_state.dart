part of 'articles_bloc.dart';

@immutable

/// articles stand to handle the state
sealed class ArticlesState {}


/// the initial state of article
/// before loading is called
final class ArticlesInitial extends ArticlesState {}

/// the loading state to handle the
/// loading of data
final class ArticlesLoading extends ArticlesState{}


/// the loaded state of articles
/// which would contain the article data
final class ArticlesLoaded extends ArticlesState{
  /// constructor for the loaded articles state
  ArticlesLoaded({
    required this.article,
    required this.articleData
});


  /// the response article data
  /// where the fetched data would be present
  final ArticlesResponseModel article;


  /// article data to define the data's got
  final List<ArticlesModel> articleData;



}


/// the error state to define if any errors
/// in handling the article data fetching
final class ArticlesError extends ArticlesState{



  /// constructor for fetching article error
  ArticlesError({required this.message});

  /// error messages to define the error
  final String message;


}



/// the error state to define if any errors --
/// in handling the article data fetching
final class ArticlesStatusError extends ArticlesState{





}

