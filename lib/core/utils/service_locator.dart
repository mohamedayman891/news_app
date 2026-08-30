import 'package:get_it/get_it.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source_impl.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source_impl.dart';
import 'package:news_app/feature/news/data/repo/news_repo_impl.dart';

final getIt = GetIt.instance;
void setup() {
  getIt.registerSingleton<ApiManager>(ApiManager());
  getIt.registerSingleton<NewsRepoImpl>(
    NewsRepoImpl(
      newsLocalDataSource: NewsLocalDataSourceImpl(),
      newsRemoteDataSource: NewsRemoteDataSourceImpl(
        apiManager: getIt.get<ApiManager>(),
      ),
    ),
  );
}
