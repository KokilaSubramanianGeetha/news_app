import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/utils/constants.dart';
import 'package:news/utils/text_widget.dart';



/// article detail content for the display of detail screen
class ArticleDetailContent extends StatelessWidget {

  /// constructor for article detail content
  const ArticleDetailContent({super.key,
    required this.article,
    required this.hasPrevious,
    required this.hasNext,
    required this.onPrevious,
    required this.onNext,
    required this.onReadFullArticle,
  });


/// article model for the display
  final ArticlesModel article;

  /// if it has previous url
  final bool hasPrevious;

  /// to check if the next url is available
  final bool hasNext;

  /// to call previous url
  final VoidCallback? onPrevious;

  /// to call next url
  final VoidCallback? onNext;
  /// to read the full article in external link
  /// on press of the button - read article
  final VoidCallback onReadFullArticle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final String imageUrl = article.imageUrl.trim();
    final String title = article.title;
    final String newsSite = article.newsSite ;
    final String publishDate = _formatDate(article.publishedAt);
    final String summary = article.summary;

    return Stack(
      children: <Widget>[
        CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Stack(
                alignment: AlignmentDirectional.bottomStart,
                children: <Widget>[
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    width: double.infinity,
                    child: imageUrl.isNotEmpty
                        ? Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 290,
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context,
                          Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (BuildContext context,
                          Object error, StackTrace? stackTrace)
                      => Container(
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: const Center(
                          child: Icon(
                              Icons.image_not_supported_outlined,
                              size: 200,
                              color:Colors.grey
                          ),
                        ),
                      ),
                    )
                        : Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color:Colors.grey,
                          size: 150,
                        ),
                      ),
                    ),
                  ),
// Scrim ensures readable contrast regardless of photo brightness
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const <double>[0.0, 0.45, 1.0],
                        colors: <Color>[
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.15),
                          Colors.black.withValues(alpha: 0.82),
                        ],
                      ),
                    ),
                  ),
                  Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child:
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: TextWidget(
                              text: newsSite,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextWidget(
                            text: title,
                            fontSize: 22,
                            color: Colors.white,
                            softWrap: true,
                            fontWeight: FontWeight.bold,
                          ),
                          if (publishDate.isNotEmpty) ...<Widget>[
                            const SizedBox(width: 10),
                            TextWidget(
                              text: publishDate,
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ],
                        ],
                      )
                  )
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 150),
              sliver: SliverList(
                delegate: SliverChildListDelegate(<Widget>[


                  const SizedBox(height: 16),
                  TextWidget(
                    text: summary,
                    softWrap: true,
                    fontSize: 15,
                  ),
                ]),
              ),
            ),
          ],
        ),

        // Top-left back button + optional quick prev/next controls
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                  child: IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                      color: blackColor,
                    ),
                  ),
                ),
                Row(
                  children: <Widget>[
                    if (hasPrevious)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withValues(alpha: 0.9),
                          child: IconButton(
                            tooltip: 'Previous article',
                            onPressed: onPrevious,
                            icon: Icon(
                              Icons.chevron_left,
                              color: blackColor,
                            ),
                          ),
                        ),
                      ),
                    if (hasNext)
                      CircleAvatar(
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                        child: IconButton(
                          tooltip: 'Next article',
                          onPressed: onNext,
                          icon: Icon(
                            Icons.chevron_right,
                            color: blackColor,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Bottom "Read full article" CTA
        Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            top: false,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: FilledButton.icon(
                onPressed: onReadFullArticle,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Read full article'),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime rawDate) {

    return DateFormat('MMM dd-yyyy').format(rawDate);
}

}