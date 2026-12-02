import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/services/articles_repository.dart';
import 'package:news/utils/constants.dart';
import 'package:news/utils/text_field_widget.dart';
import 'package:news/utils/text_widget.dart';
import 'package:news/view/screens/no_internet_screen.dart';
import 'package:news/view/widgets/articles_list_grid_view.dart';
import 'package:news/view/widgets/articles_list_widget.dart';
import 'package:news/view_models/articles_bloc/articles_bloc.dart';
import 'package:news/view_models/internet_conn_bloc/internet_connection_bloc.dart';


/// articles page where the list of articles are
/// displayed
class ArticlesPage extends StatefulWidget {

  /// constructor for articles page - listing
  const ArticlesPage({super.key});

  @override
  State<ArticlesPage> createState() => _ArticlesPageState();
}

class _ArticlesPageState extends State<ArticlesPage> {
  final TextEditingController searchController = TextEditingController();
  late final FocusNode _searchFocusNode;
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    _searchFocusNode = FocusNode();
    _scrollController.addListener(_onScroll);
  }


  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final double maxScroll = _scrollController.position.maxScrollExtent;
    final double currentScroll = _scrollController.offset;
    final ScrollDirection scrollDirection =
        _scrollController.position.userScrollDirection;

    final ArticlesState currentState = context.read<ArticlesBloc>().state;
    if (currentState is! ArticlesLoaded ||
        searchController.text.isNotEmpty ) {
      return;
    }

    // 1. Scrolling DOWN & near the BOTTOM -> Call NEXT URL
    if (scrollDirection == ScrollDirection.reverse &&
        currentScroll >= (maxScroll - 200) &&
        currentState.article.nextUrl.isNotEmpty) {
      context.read<ArticlesBloc>().add(
        GetPrevNextArticlesEvent(url: currentState.article.nextUrl),
      );
    }


  }



  @override
  void dispose() {
    _searchFocusNode.dispose();
    searchController.dispose();
    _scrollController.removeListener(_onScroll);
    super.dispose();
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
            ArticlesBloc(articlesRepository: ArticlesRepository()
            ).add(GetArticlesEvent());
            Navigator.pop(context);
          })
          ));
        }


      },
        child: RefreshIndicator(
          onRefresh: () async {
            ArticlesBloc(articlesRepository: ArticlesRepository()
            ).add(GetArticlesEvent());
          },
          child: LayoutBuilder(
              builder: (BuildContext context,BoxConstraints constraints) {
                final bool useGrid = constraints.maxWidth > 600;
                return Scaffold(
                  body: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(15, 50, 15, 0),
                        child: CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: IconButton(
                                onPressed: () => Navigator.maybePop(context),
                                icon: Icon(Icons.arrow_back_ios_new,
                                  color: blackColor,),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: TextWidget(
                          text: 'Discover',
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: TextWidget(
                          text: 'News from all around the world',

                          fontSize: 14,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                        child: TextFieldNoBorderWidget(
                          key: const Key('search_device'),

                          controller: searchController,
                          prefix: SizedBox(
                            height: 25,
                            width: 25,
                            child: Icon(Icons.search, color: darkGrey,),
                          ),
                          labelText: 'Search',
                          fieldColor: Colors.grey.shade200,
                          onChanged: (String value) {
                            final ArticlesState currentState = context
                                .read<ArticlesBloc>()
                                .state;
                            if (currentState is ArticlesLoaded) {
                              context.read<ArticlesBloc>().add(
                                SearchArticles(
                                  articleResponseData: currentState.article,
                                  searchText: value,
                                ),
                              );
                            }
                          },
                        ),
                      ),

                      Expanded(
                child: BlocBuilder<ArticlesBloc, ArticlesState>(
                  builder: (BuildContext context, ArticlesState state) {
                    if (state is ArticlesLoaded) {
                      final List<ArticlesModel> articles = state.articleData;

                      return Column(
                        children: <Widget>[


                          if(articles.isEmpty)
                            const Center(
                              child: Text('No articles found'),
                            ),


                          if(useGrid)
                            Expanded(child:
                            GridView.builder(
                              controller: _scrollController,
                              itemCount: articles.length,
                              gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.78,
                              ),
                              itemBuilder: (BuildContext context, int index) {
                                return ArticlesGridWidget(
                                  index: index,
                                  article: articles[index],
                                );
                              },
                            )),

                          if(!useGrid)
                            Expanded(
                              child: ListView.builder(
                                controller: _scrollController,
                                itemCount: articles.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return ArticlesListWidget(
                                      index: index,
                                      article: articles[index]);
                                },
                              ),
                            ),
                        ],
                      );
                    }

                    if(state is ArticlesStatusError){

                      return const Center(
                        child: TextWidget(
                          text: 'Server Error!.Try again Later!',
                        ),
                      );

                    }


                    if (state is ArticlesError) {
                      return Center(
                        child: Text(state
                            .message),
                      );
                    }
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }
          ),
        )
    );
  }
}