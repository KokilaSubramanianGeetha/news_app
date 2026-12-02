
import 'package:news/models/articles_model.dart';


/// article response model for
/// the data fetched from an api
class ArticlesResponseModel {
/// constructor for
  /// article response model
ArticlesResponseModel({

    required this.count,
    required this.results,
    required this.nextUrl,
  required this.previousUrl

});
/// method to read data json from the
  /// api and convert to model to read easily
factory ArticlesResponseModel.fromJson(Map<String,dynamic> json){


  return ArticlesResponseModel(
      count: json['count'],
     results: (json['results'] as List<dynamic>? ?? <dynamic>[])
          .map((item) => ArticlesModel.fromJson(item as Map<String, dynamic>))
          .toList(),

      nextUrl: json['next'] ?? '',
      previousUrl: json['previous'] ?? '');


}


  /// previous url provided in
  /// the api
  final String previousUrl;

  /// next url provided in
  /// the api
  final String nextUrl;


  /// list of articles in the api
  final List<ArticlesModel> results;

/// integer count provided in the api
   final int count;


}