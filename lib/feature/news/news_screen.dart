import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/model/category_dm.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/core/widgets/app_drawer.dart';
import 'package:news_app/feature/news/presentation/manager/sources_cubit/sources_cubit.dart';
import 'package:news_app/feature/news/presentation/view/widgets/article_list.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key, required this.categoryDM});
  final CategoryDM categoryDM;

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List<ArticleDM> currentArticles = [];
  @override
  void initState() {
    context.read<SourcesCubit>().loadSources(widget.categoryDM.name);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var theme = context.theme;
    return Scaffold(
      drawer: AppDrawer(showGotoHome: true),
      appBar: AppBar(
        title: Text(
          widget.categoryDM.name,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.secondary,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                GoRouter.of(
                  context,
                ).push(AppRouter.kSearchScreen, extra: currentArticles);
              },
              child: Padding(
                padding: EdgeInsets.only(right: 16),
                child: Image.asset(
                  AppAssets.icSearch,
                  color: theme.secondaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<SourcesCubit, SourcesState>(
        builder: (context, state) {
          if (state is SourcesSuccess) {
            return buildTabBar(state.sources, context);
          } else if (state is SourcesFailure) {
            return Center(
              child: Text(
                state.errorMessage,
                style: TextStyle(color: AppColors.red),
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget buildTabBar(List<SourceDM> sources, BuildContext context) {
    var theme = context.theme;
    var tabs = sources.map((source) => buildTabItem(source)).toList();
    var articleList = sources
        .map(
          (source) => ArticleList(
            sourceDM: source,
            onArticlesLoaded: (articles) {
              currentArticles = articles;
            },
          ),
        )
        .toList();
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            labelColor: theme.secondaryColor,
            labelStyle: theme.textTheme.bodyMedium,
            unselectedLabelStyle: theme.textTheme.bodySmall,
            tabAlignment: TabAlignment.start,
            tabs: tabs,
          ),
          Expanded(child: TabBarView(children: articleList)),
        ],
      ),
    );
  }

  Widget buildTabItem(SourceDM source) {
    return Text(source.name ?? "Unknown");
  }
}
