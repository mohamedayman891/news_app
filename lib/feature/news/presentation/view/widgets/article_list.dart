import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/presentation/manager/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/presentation/manager/articles_cubit/articles_state.dart';
import 'package:news_app/feature/news/presentation/view/widgets/build_articles_list_view.dart';

class ArticleList extends StatefulWidget {
  const ArticleList({
    super.key,
    required this.sourceDM,
    required this.onArticlesLoaded,
  });
  final SourceDM sourceDM;
  final Function(List<ArticleDM>) onArticlesLoaded;

  @override
  State<ArticleList> createState() => _ArticleListState();
}

class _ArticleListState extends State<ArticleList> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(scrollListener);
    context.read<ArticlesCubit>().loadArticles(widget.sourceDM.id!);
  }

  void scrollListener() async {
    var currentPositions = scrollController.position.pixels;
    var maxScrollLength = scrollController.position.maxScrollExtent;
    if (currentPositions >= 0.7 * maxScrollLength) {
      await BlocProvider.of<ArticlesCubit>(
        context,
      ).loadMoreArticles(widget.sourceDM.id!);
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArticlesCubit, ArticlesState>(
      builder: (context, state) {
        if (state is ArticlesSuccess) {
          var articles = state.articles;
          widget.onArticlesLoaded(articles);
          return Center(
            child: BuildArticlesListView(
              article: articles,
              scrollController: scrollController,
              itemCount: state.hasReachedMax
                  ? state.articles.length
                  : state.articles.length + 1,
            ),
          );
        } else if (state is ArticlesFailure) {
          return Center(child: Text(state.errorMessage));
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );

    // FutureBuilder<List<ArticleDM>>(
    //   future: ApiManager().loadArticles(widget.sourceDM.id!),
    //   builder: (context, snapshot) {
    //     if (snapshot.hasData) {
    //       var articles = snapshot.data!;
    //       widget.onArticlesLoaded(articles);
    //       return BuildArticlesListView(article: articles);
    //     } else if (snapshot.hasError) {
    //       return Text(
    //         snapshot.error.toString(),
    //         style: TextStyle(color: AppColors.red),
    //       );
    //     } else {
    //       return Center(child: CircularProgressIndicator());
    //     }
    //   },
    // );
  }
}
