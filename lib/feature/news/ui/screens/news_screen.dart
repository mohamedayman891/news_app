import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/feature/home/ui/screen/widgets/app_drawer.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/ui/cubit/sources_cubit/sources_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/ui/screens/widgets/article_list_builder.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key, required this.category});
  final Category category;

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List<Article> currentArticles = [];
  @override
  void initState() {
    context.read<SourcesCubit>().loadSources(widget.category.name);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(showGotoHome: true),
      appBar: AppBar(
        title: Text(
          widget.category.name,
          style: context.theme.textTheme.bodyMedium?.copyWith(
            color: context.theme.colorScheme.secondary,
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
              child: Image.asset(
                AppAssets.icSearch,
                color: context.theme.secondaryColor,
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<SourcesCubit, SourcesState>(
        builder: (context, state) {
          if (state is SourcesSuccess) {
            return buildTabBar(state.sources);
          } else if (state is SourcesFailure) {
            return Center(child: Text(state.errorMessage));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget buildTabBar(List<Source> sources) {
    var tabs = sources.map((source) => buildTabItem(source)).toList();
    var articleList = sources
        .map(
          (source) => BlocProvider(
            create: (context) => getIt<ArticlesCubit>(),
            child: ArticleListBuilder(
              source: source,
              onSearchArticles: (articles) {
                currentArticles = articles;
              },
            ),
          ),
        )
        .toList();
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: tabs,
          ),
          Expanded(child: TabBarView(children: articleList)),
        ],
      ),
    );
  }

  Widget buildTabItem(Source source) {
    return Text(source.name);
  }
}
