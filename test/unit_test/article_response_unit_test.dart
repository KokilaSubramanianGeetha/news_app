import 'package:flutter_test/flutter_test.dart';
import 'package:news/models/articles_response_model.dart';

import '../mocks/article_sample_json_data.dart';

void main() {
  group('ArticlesResponseModel', () {
    test('fromJson parses valid sample JSON response properly', () {
      final ArticlesResponseModel result =
      ArticlesResponseModel.fromJson(jsonArticleData);

      expect(result, isA<ArticlesResponseModel>());
      expect(result.results, isNotNull);
      expect(result.results, isNotEmpty);
    });

    test('fromJson handles empty results list cleanly', () {
      final Map<String, dynamic> emptyJson = <String, dynamic>{
        'count': 0,
        'next': null,
        'previous': null,
        'results': <dynamic>[],
      };

      final ArticlesResponseModel result =
      ArticlesResponseModel.fromJson(emptyJson);

      expect(result.results, isEmpty);
      expect(result.nextUrl, isEmpty);
    });
  });
}