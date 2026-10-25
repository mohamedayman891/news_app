import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_state.dart';
import 'package:news_app/feature/news/ui/screens/widgets/articles_item_list_view.dart';

class ArticleList extends StatefulWidget {
  const ArticleList({
    super.key,
    required this.source,
    required this.onSearchArticles,
  });

  final Source source;
  final ValueChanged<List<Article>> onSearchArticles;

  @override
  State<ArticleList> createState() => _ArticleListState();
}

class _ArticleListState extends State<ArticleList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.7) {
          context.read<ArticlesCubit>().loadArticles(widget.source.id);
        }
      });
    context.read<ArticlesCubit>().loadArticles(widget.source.id);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ArticlesCubit, ArticlesState>(
      listener: (context, state) {
        if (state is ArticlesSuccess) {
          widget.onSearchArticles(state.articles);
        }
      },
      builder: (context, state) {
        if (state is ArticlesSuccess) {
          var articles = state.articles;
          return ArticlesItemListView(
            article: articles,
            scrollController: _scrollController,
          );
        }
        if (state is ArticlesFailure) {
          return Center(child: Text(state.errorMessage));
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
