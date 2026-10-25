import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_cubit.dart';
import 'package:news_app/feature/home/ui/screen/home_screen.dart';
import 'package:news_app/feature/news/ui/screens/news_screen.dart';
import 'package:news_app/feature/news/ui/screens/search_screen.dart';
import 'package:news_app/feature/splash/splash_screen.dart';

abstract class AppRouter {
  static final kStartScreen = '/startScreen';
  static final kHomeScreen = '/homeScreen';
  static final kNewsScreen = '/newsScreen';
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
          final category = state.extra as Category?;
          return NewsScreen(
            category:
                category ??
                const Category(name: "", imageDark: "", imageLight: ""),
          );
        },
      ),
      GoRoute(
        path: kSearchScreen,
        builder: (context, state) {
          final articles = state.extra as List<Article>? ?? [];
          return BlocProvider(
            create: (context) => getIt<SearchArticleCubit>(),
            child: SearchScreen(articles: articles),
          );
        },
      ),
    ],
  );
}
