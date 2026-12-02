import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/models/articles_response_model.dart';

import 'package:news/utils/constants.dart';


/// articles repo to call thee apis
class ArticlesRepository {



  /// read the url ref from the constants
  /// declared
  final String articlesUrl = url;


  /// get articles method
  /// to fetch the data
  /// if success return the data
  /// else the corresponding error messages
  Future<dynamic> getArticles({String? url})async{

/// try catch block to handle errors
    try {

      /// parsing of url
      final Uri articleUrl = Uri.parse(url ?? articlesUrl);

      /// header to be attached at api call
      final Map<String, String> headers = <String, String>{
        'Content-Type': 'application/json',
      };

      /// api call
      final http.Response response = await http.get(articleUrl,
          headers: headers);
      if (response.statusCode == 200) {
        /// json decode of the response fetched
        final Map<String, dynamic> data = json.decode(response.body);


        /// if results is present
        /// then the data is correct and
        /// proceed for success response that is converted to model data
        if (data.containsKey('results')) {
          final ArticlesResponseModel res =
          ArticlesResponseModel.fromJson(data);
          return res;
        } else {
          /// error case response
          return 'Error Getting Data';
        }
      }

      else {
        /// status code error response
        return false;
      }
    }on Exception catch(e){
      /// catch - error case response\
      return e;
    }
  }



}