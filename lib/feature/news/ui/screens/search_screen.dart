import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_state.dart';
import 'package:news_app/feature/news/ui/screens/widgets/articles_item_list_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.articles});
  final List<Article> articles;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchController;
  late ScrollController scrollController;
  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    scrollController = ScrollController();
    context.read<SearchArticleCubit>().loadInitialArticles(widget.articles);
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: context.theme.colorScheme.secondary,
        width: 1,
      ),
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
                    color: context.theme.colorScheme.secondary,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 16, top: 16, bottom: 12),
                    child: TextField(
                      cursorColor: context.theme.colorScheme.secondary,
                      style: context.theme.textTheme.bodyMedium,
                      controller: searchController,
                      onChanged: (value) {
                        context.read<SearchArticleCubit>().onQueryChanged(
                          value,
                        );
                      },
                      decoration: InputDecoration(
                        prefixIcon: Image.asset(
                          AppAssets.icSearch,
                          color: context.theme.secondaryColor,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            searchController.clear();
                            context.read<SearchArticleCubit>().clearSearch();
                          },
                          icon: Icon(
                            Icons.close,
                            color: context.theme.colorScheme.secondary,
                          ),
                        ),
                        hintText: 'Search',
                        hintStyle: context.theme.textTheme.titleMedium
                            ?.copyWith(fontSize: 20),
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
                    return Expanded(
                      child: Center(
                        child: Text(
                          searchController.text.trim().isEmpty
                              ? 'Search for articles'
                              : 'No articles found',
                        ),
                      ),
                    );
                  }
                  return Expanded(
                    child: ArticlesItemListView(
                      article: state.articles,
                      scrollController: scrollController,
                    ),
                  );
                } else if (state is SearchArticleFailure) {
                  return Expanded(
                    child: Center(child: Text(state.errorMessage)),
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
