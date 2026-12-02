part of 'articles_bloc.dart';

@immutable
/// articles event class to handle the events in article fetch and display
sealed class ArticlesEvent {}


/// get articles event to handle  the fetching of data
/// in case of previous or next
class GetPrevNextArticlesEvent extends ArticlesEvent{
  /// constructor for getting the articles
  GetPrevNextArticlesEvent({required this.url});

  /// previous or next url if
  /// any passed to fetch link
  final String url;


}



/// search articles to search the articles list
class SearchArticles extends ArticlesEvent{
  /// constructor to handle the search activity
  SearchArticles({required this.searchText,
  required this.articleResponseData});

/// the article response data got from the server
  final ArticlesResponseModel articleResponseData;

  /// search text for searching
  final String searchText;
}



/// get articles event to handle  the fetching of data
class GetArticlesEvent extends ArticlesEvent{

  /// constructor for getting the articles
  GetArticlesEvent();


}