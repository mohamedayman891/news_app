import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_state.dart';
import 'package:news_app/feature/news/ui/screens/widgets/articles_item_list_view.dart';

class ArticleListBuilder extends StatefulWidget {
  const ArticleListBuilder({
    super.key,
    required this.source,
    required this.onSearchArticles,
  });

  final Source source;
  final ValueChanged<List<Article>> onSearchArticles;

  @override
  State<ArticleListBuilder> createState() => _ArticleListBuilderState();
}

class _ArticleListBuilderState extends State<ArticleListBuilder> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    context.read<ArticlesCubit>().loadArticles(widget.source.id);
    _scrollController = ScrollController()
      ..addListener(() {
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.7) {
          context.read<ArticlesCubit>().loadArticles(widget.source.id);
        }
      });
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
          return Center(
            child: Text(
              state.errorMessage,
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: AppColors.red,
              ),
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
