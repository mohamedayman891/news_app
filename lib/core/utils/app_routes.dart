import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/core/model/category_dm.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/repo/news_repo_impl.dart';
import 'package:news_app/feature/news/presentation/manager/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/presentation/manager/search_article_cubit/search_article_cubit.dart';
import 'package:news_app/feature/news/presentation/manager/sources_cubit/sources_cubit.dart';
import 'package:news_app/feature/home/home_screen.dart';
import 'package:news_app/feature/news/presentation/view/widgets/article_bottom_sheet.dart';
import 'package:news_app/feature/news/news_screen.dart';
import 'package:news_app/feature/news/search_screen.dart';
import 'package:news_app/feature/splash/splash_screen.dart';

abstract class AppRouter {
  static final kStartScreen = '/startScreen';
  static final kHomeScreen = '/homeScreen';
  static final kNewsScreen = '/newsScreen';
  static final kArticleBottomSheet = '/articleBottomSheet';
  static final kSearchScreen = '/searchScreen';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: kHomeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: kNewsScreen,
        builder: (context, state) {
          final category = state.extra as CategoryDM?;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => ArticlesCubit(getIt.get<ApiManager>()),
              ),
              BlocProvider(
                create: (context) =>
                    SourcesCubit(newsRepo: getIt.get<NewsRepoImpl>()),
              ),
            ],
            child: NewsScreen(
              categoryDM:
                  category ??
                  CategoryDM(name: "", imageDark: "", imageLight: ""),
            ),
          );
        },
      ),
      GoRoute(
        path: kArticleBottomSheet,
        builder: (context, state) {
          final article = state.extra as ArticleDM?;
          return ArticleBottomSheet(
            article: article ?? ArticleDM(title: "", urlToImage: "", url: ""),
          );
        },
      ),
      GoRoute(
        path: kSearchScreen,
        builder: (context, state) {
          final articles = state.extra as List<ArticleDM>? ?? [];
          return BlocProvider(
            create: (context) => SearchArticleCubit(),
            child: SearchScreen(articles: articles),
          );
        },
      ),
    ],
  );
}
