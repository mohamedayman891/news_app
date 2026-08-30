import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/presentation/manager/search_article_cubit/search_article_cubit.dart';
import 'package:news_app/feature/news/presentation/manager/search_article_cubit/search_article_state.dart';
import 'package:news_app/feature/news/presentation/view/widgets/build_articles_list_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.articles});
  final List<ArticleDM> articles;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController controller = TextEditingController();
  ScrollController scrollController = ScrollController();
  @override
  void initState() {
    scrollController = ScrollController();
    super.initState();
    context.read<SearchArticleCubit>().loadArticles(widget.articles);
  }

  @override
  Widget build(BuildContext context) {
    var theme = context.theme;
    var border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: theme.colorScheme.secondary, width: 1),
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    GoRouter.of(context).pop();
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: theme.colorScheme.secondary,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 16, top: 16, bottom: 12),
                    child: TextField(
                      cursorColor: theme.colorScheme.secondary,
                      style: theme.textTheme.bodyMedium,
                      controller: controller,
                      onChanged: (value) {
                        context.read<SearchArticleCubit>().searchArticles(
                          value,
                        );
                      },
                      decoration: InputDecoration(
                        prefixIcon: Image.asset(
                          AppAssets.icSearch,
                          color: theme.secondaryColor,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            controller.clear();
                            context.read<SearchArticleCubit>().clearSearch();
                          },
                          icon: Icon(
                            Icons.close,
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                        hintText: 'Search',
                        hintStyle: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 20,
                        ),
                        border: border,
                        focusedBorder: border,
                        enabledBorder: border,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            BlocBuilder<SearchArticleCubit, SearchArticleState>(
              builder: (context, state) {
                if (state is SearchArticleSuccess) {
                  if (state.articles.isEmpty) {
                    return const Expanded(
                      child: Center(child: Text('No articles found')),
                    );
                  }
                  return Expanded(
                    child: BuildArticlesListView(
                      article: state.articles,
                      scrollController: scrollController,
                      itemCount: state.articles.length,
                    ),
                  );
                } else if (state is SearchArticleEmpty) {
                  return Expanded(
                    child: const Center(child: Text('No articles found')),
                  );
                } else {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
