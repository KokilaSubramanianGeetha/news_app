import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/utils/constants.dart';
import 'package:news/utils/text_widget.dart';
import 'package:news/view/screens/article_detail_page.dart';



/// the widget to display the articles as a list
/// a single widget - article card
class ArticlesListWidget extends StatelessWidget {
  /// constructor for the article card -list widget
  const ArticlesListWidget({super.key,
    required this.index,
  required this.article});

/// index of the article
  final int index;

  /// the article model for
  /// which the data is displayed
  /// - displayed as a list of the specified class
  final ArticlesModel article;

  @override
  Widget build(BuildContext context) {


    final String articleTime = DateFormat('MMM dd,yyyy').format(
      article.publishedAt
    );

    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute<void>
          (builder: (BuildContext context)
             => ArticleDetailPage(

               id:article.id,
               index:index
             )));
      },
      child: Padding(

        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                  article.imageUrl,
                width: 130,
              fit:BoxFit.cover,
              height: 130,
                loadingBuilder: (BuildContext context,
                    Widget child, ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) return child;
                  // ✅ finished loading
                  return SizedBox(
                    width: 130,
                    height: 130,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            (loadingProgress.expectedTotalBytes ?? 1)
                            : null, // Shows progress if available
                      ),
                    ),
                  );
                },
                errorBuilder: (BuildContext context,
                    Object error, StackTrace? stackTrace) =>
                   const Icon(Icons.image_not_supported_outlined,
                   size: 130,)

              ),
            ),
            const SizedBox(width: 5,),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TextWidget(
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                      text: article.title,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 15,),

                  Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.grey.shade200,
                        child: Icon(Icons.person,
                          color:blackColor,size: 20,),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4.0),
                        child: TextWidget(
                          fontSize: 14,

                          text: article.authors.first.name,
                        color: darkGrey,),
                      ),


                    ],
                  ),
                  const SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 4.0),
                    child: TextWidget(text: 'Published On - $articleTime',
                      fontSize: 12,
                      color: darkGrey,),
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
