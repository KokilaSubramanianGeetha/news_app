import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/utils/constants.dart';
import 'package:news/utils/text_widget.dart';
import 'package:news/view/screens/article_detail_page.dart';

/// Widget to display a single article card inside a GridView.
class ArticlesGridWidget extends StatelessWidget {
  /// Creates an article card for grid layouts.
  const ArticlesGridWidget({
    super.key,
    required this.index,
    required this.article,
  });

  /// Index of the article in the collection.
  final int index;

  /// Article data model.
  final ArticlesModel article;

  @override
  Widget build(BuildContext context) {
    final String articleTime = DateFormat('MMM dd, yyyy').format(
      article.publishedAt,
    );
    final String authorName = article.authors.isNotEmpty
        ? article.authors.first.name
        : 'Unknown Author';

    return SizedBox(
      height: 100,
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => ArticleDetailPage(
                  id: article.id,
                  index: index,
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                flex: 5,
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (
                        BuildContext context,
                        Widget child,
                        ImageChunkEvent? loadingProgress,
                        ) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              (loadingProgress.expectedTotalBytes ?? 1)
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                        ) =>
                    const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 36,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      TextWidget(
                        text: article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              CircleAvatar(
                                radius: 11,
                                backgroundColor: Colors.grey.shade200,
                                child: Icon(
                                  Icons.person,
                                  color: blackColor,
                                  size: 14,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: TextWidget(
                                  text: authorName,
                                  fontSize: 12,
                                  color: darkGrey,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          TextWidget(
                            text: 'Published On - $articleTime',
                            fontSize: 11,
                            color: darkGrey,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}