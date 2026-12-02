


import 'package:news/models/author_model.dart';


/// articles model class to read and use the
/// articles
class ArticlesModel {
  /// constructor for the articles model class
  /// with all necessary field marked
  ArticlesModel({
  required this.id,
  required this.authors,
  required this.title,
  required this.url,
  required this.imageUrl,
  required this.newsSite,
  required this.summary,
  required this.publishedAt,
  required this.updatedAt,
  required this.featured,
  required this.events,
  required this.launches
});
  /// method to read the news article from the list
factory ArticlesModel.fromJson(Map<String,dynamic> json){

  return ArticlesModel(
      id: json['id'],
    authors: (json['authors'] as List<dynamic>? ?? <dynamic>[])
        .map((item) => AuthorModel.fromJson(item as Map<String, dynamic>))
        .toList(),
      title: json['title'],
      url: json['url'],
      imageUrl: json['image_url'],
      newsSite: json['news_site'],
      summary:json['summary'],
      publishedAt: DateTime.parse(json['published_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
  featured: json['featured'] as bool? ?? false,
  events: (json['events'] as List<dynamic>?) ?? <dynamic>[],
  launches: (json['launches'] as List<dynamic>?) ?? <dynamic>[],);
}



/// sample single data for reference
// "id": 41001,
// "title": "NASA Science, Cargo Launch Aboard Northrop Grumman CRS-25",
// "authors": [
// {
// "name": "NASA",
// "socials": null
// }
// ],
// "url": "https://www.nasa.gov/news-release/nasa-science-cargo-launch-aboard-northrop-grumman-crs-25/",
// "image_url": "https://www.nasa.gov/wp-content/uploads/2026/11/blog-cygnusxl-ng25-112926.jpg",
// "news_site": "NASA",
// "summary": "NASA is sending more science investigations,
// technology demonstrations, and crew supplies to the International Space
// Station following the successful launch of the agency’s Northrop Grumman
// Commercial Resupply Services 25 mission, or Northrop Grumman CRS-25.
// The company’s Cygnus XL spacecraft, carrying approximately 11,000
// pounds of cargo to the orbiting laboratory, launched at 10:47 a.m.
// EST Sunday […]",
// "published_at": "2026-11-29T20:17:39Z",
// "updated_at": "2026-11-29T20:20:10.843418Z",
// "featured": false,
// "launches": [],
// "events": []


  /// the reference id for the article
  final int id;
  /// authors of the article with name and socials
  final List<AuthorModel> authors;

  /// title of the article
  final String title;

/// content url to show the url of the news reference
  final String url;

  /// image url for the news reference
  final String imageUrl;

  ///news site where the news is provided
  final String newsSite;

  /// summary of the news
  final String summary;

  /// initial published date of news
  final DateTime publishedAt;

  /// updated date to define when the updates where made
  final DateTime updatedAt;


  /// featured bool tag to know the status of news
  final bool featured;


  /// list of events if any provided
  final List<dynamic> events;

  /// list of launches if any provided
  final List<dynamic> launches;






}


