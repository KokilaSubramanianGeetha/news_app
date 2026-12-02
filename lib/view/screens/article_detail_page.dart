
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/services/articles_repository.dart';
import 'package:news/view/screens/no_internet_screen.dart';
import 'package:news/view/widgets/article_detail_widget.dart';
import 'package:news/view/widgets/pagination_helper.dart' show PaginationTailPage;
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';
import 'package:url_launcher/url_launcher.dart';



/// article detail page
/// that displays detail of a single article and provides
/// pagination to move between the articles
class ArticleDetailPage extends StatefulWidget {

  /// constructor for the article
  /// detail page
  const ArticleDetailPage({
    super.key,
    required this.id,
    required this.index,
  });

  /// integer - id provided in the article
  final int id;

  /// index of the article in bloc data
  final int index;

  @override
  State<ArticleDetailPage> createState() => _ArticleDetailPageState();
}

class _ArticleDetailPageState extends State<ArticleDetailPage> {

  /// page controller to handle pagination
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.index);

    // Prefetch next page if user opened near the end of the loaded list
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      checkAndFetchNextPage(context.read<ArticlesBloc>().state, widget.index);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }


  /// to check and fetch the next page article
  void checkAndFetchNextPage(ArticlesState state, int currentIndex) {
    final int totalLoaded =state is ArticlesLoaded ?
                          state.articleData.length : 0;
    if (totalLoaded == 0) return;

    // Fetch next page when within 2 items of the end (and no duplicate load)
    if (currentIndex >= totalLoaded - 2 )
       {
         final ArticlesState currentState = context.read<ArticlesBloc>().state;
         if (currentState is ArticlesLoaded){
      context.read<ArticlesBloc>().add(
          GetPrevNextArticlesEvent(
              url: currentState.article.nextUrl));
    }}
  }


  /// launch url for the article
  /// whose detail is being viewed
  Future<void> openArticleUrl(BuildContext context, String rawUrl) async {
    final Uri? uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
      showSnackBar(context, 'Invalid article URL');
      return;
    }

    final bool launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      showSnackBar(context, 'Could not open the article in browser');
    }
  }



  /// display snack bar at needed areas
  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetConnectionBloc,InternetConnectionState>(
      listener: (BuildContext context, InternetConnectionState internetState) {

        if(internetState is InternetDisconnected){
          Navigator.push(context, MaterialPageRoute<void>(
              builder:
                  (BuildContext context)=>


                  NoInternetScreen(onTapAction: (){
                    ArticlesBloc(
                      articlesRepository: ArticlesRepository()

                    ).add(GetArticlesEvent());
                    Navigator.pop(context);
                  })
          ));
        }


      },
  child: Scaffold(
      body: BlocBuilder<ArticlesBloc, ArticlesState>(
        builder: (BuildContext context, ArticlesState state) {
          final List<ArticlesModel> articles = state is ArticlesLoaded?
           state.articleData : <ArticlesModel>[];
           final bool hasTrailingPage = state is ArticlesLoaded?
                            state.article.nextUrl != ''
                                || state.article.nextUrl.isEmpty:false;
          final int itemCount = articles.length + (hasTrailingPage ? 1 : 0);

          if (articles.isEmpty) {
            return const Center(child: Text('No articles available'));
          }

          return PageView.builder(
            controller: _pageController,
            itemCount: itemCount,
            onPageChanged: (int pageIndex) {
              checkAndFetchNextPage(state, pageIndex);
            },
            itemBuilder: (BuildContext context, int pageIndex) {
              // Trailing page at the end of loaded list for pagination / retry
              if (pageIndex >= articles.length) {
                return PaginationTailPage(
                  isLoadingMore:false,
                  hasError: state is ArticlesError ||
                  state is ArticlesStatusError,
                  errorMessage: state is ArticlesError ? '' : '',
                  onRetry: () {
                    context.read<ArticlesBloc>().add(
                       GetArticlesEvent(),
                    );
                  },
                );
              }

              final ArticlesModel  article = articles[pageIndex];
              final bool hasPrevious = pageIndex > 0;
              final bool hasNext = pageIndex < articles.length - 1
                   || hasTrailingPage;

              return ArticleDetailContent(
                article: article,
                hasPrevious: hasPrevious,
                hasNext: hasNext,
                onPrevious: hasPrevious
                    ? () => _pageController.previousPage(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                )
                    : null,
                onNext: hasNext
                    ? () => _pageController.nextPage(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                )
                    : null,
                onReadFullArticle: () =>
                    openArticleUrl(
                        context, article.url),
              );
            },
          );
        },
      ),
    ),
);
  }
}