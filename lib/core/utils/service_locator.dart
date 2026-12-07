import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:news_app/core/api/api_manager.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source_impl.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source_impl.dart';
import 'package:news_app/feature/news/data/repo/news_repo_impl.dart';
import 'package:news_app/feature/news/data/mappers/sources_mapper.dart';
import 'package:news_app/feature/news/data/mappers/articles_mapper.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';
import 'package:news_app/feature/news/domain/use_case/load_articles_use_case.dart';
import 'package:news_app/feature/news/domain/use_case/load_sources_use_case.dart';
import 'package:news_app/feature/news/domain/use_case/search_articles_use_case.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_cubit.dart';
import 'package:news_app/feature/news/ui/cubit/sources_cubit/sources_cubit.dart';
import 'package:news_app/feature/home/data/data_sources/local_data_source/home_local_data_source.dart';
import 'package:news_app/feature/home/data/data_sources/local_data_source/home_local_data_source_impl.dart';
import 'package:news_app/feature/home/data/mappers/category_mapper.dart';
import 'package:news_app/feature/home/data/repo/home_repo_impl.dart';
import 'package:news_app/feature/home/domain/repo/home_repo.dart';
import 'package:news_app/feature/home/domain/use_case/load_categories_use_case.dart';
import 'package:news_app/feature/home/ui/cubit/home_cubit/home_cubit.dart';

final getIt = GetIt.instance;
void setup() {
  getIt.registerSingleton<ApiManager>(ApiManager());
  getIt.registerLazySingleton<CategoryMapper>(() => CategoryMapper());
  getIt.registerLazySingleton<SourcesMapper>(() => SourcesMapper());
  getIt.registerLazySingleton<ArticlesMapper>(() => ArticlesMapper());
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());
  getIt.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<NewsLocalDataSource>(
    () => NewsLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(apiManager: getIt<ApiManager>()),
  );
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(
      homeLocalDataSource: getIt<HomeLocalDataSource>(),
      categoryMapper: getIt<CategoryMapper>(),
    ),
  );
  getIt.registerLazySingleton<LoadCategoriesUseCase>(
    () => LoadCategoriesUseCase(homeRepo: getIt<HomeRepo>()),
  );
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(loadCategoriesUseCase: getIt<LoadCategoriesUseCase>()),
  );
  getIt.registerSingleton<NewsRepo>(
    NewsRepoImpl(
      newsLocalDataSource: getIt<NewsLocalDataSource>(),
      newsRemoteDataSource: getIt<NewsRemoteDataSource>(),
      sourcesMapper: getIt<SourcesMapper>(),
      articlesMapper: getIt<ArticlesMapper>(),
      connectivity: getIt<Connectivity>(),
    ),
  );
  getIt.registerSingleton<LoadSourcesUseCase>(
    LoadSourcesUseCase(newsRepo: getIt<NewsRepo>()),
  );
  getIt.registerFactory<SourcesCubit>(
    () => SourcesCubit(loadSourcesUseCase: getIt<LoadSourcesUseCase>()),
  );
  getIt.registerSingleton<LoadArticlesUseCase>(
    LoadArticlesUseCase(newsRepo: getIt<NewsRepo>()),
  );
  getIt.registerFactory<ArticlesCubit>(
    () => ArticlesCubit(loadArticlesUseCase: getIt<LoadArticlesUseCase>()),
  );
  getIt.registerSingleton<SearchArticlesUseCase>(
    SearchArticlesUseCase(newsRepo: getIt<NewsRepo>()),
  );
  getIt.registerFactory<SearchArticleCubit>(
    () => SearchArticleCubit(
      searchArticlesUseCase: getIt.get<SearchArticlesUseCase>(),
    ),
  );
  ///////////////////////////////////////////////
  // void configUiLayer() {
  //   getIt.registerFactory<SourcesCubit>(() =>SourcesCubit(loadSourceUseCase: getIt()));
  // }
  // void configDomainLayer() {
  //   getIt.registerFactory<LoadSourceUseCase>(() =>LoadSourceUseCase(newsRepo: getIt()));
  // }

  // void configDataLayer() {
  //   getIt.registerFactory<NewsRepo>(
  //     () => NewsRepoImpl(
  //       newsLocalDataSource: getIt(),
  //       newsRemoteDataSource: getIt(),
  //       sourcesMapper: getIt(),
  //       connectivity: getIt(),
  //     ),
  //   );
  //   getIt.registerFactory(() => ApiManager());
  //   getIt.registerFactory(() => SourcesMapper());
  //   getIt.registerFactory(() => Connectivity());
  //   getIt.registerFactory<NewsRemoteDataSource>(
  //     () => NewsRemoteDataSourceImpl(apiManager: getIt()),
  //   );
  //   getIt.registerFactory<NewsLocalDataSource>(() => NewsLocalDataSourceImpl());
  // }
}
