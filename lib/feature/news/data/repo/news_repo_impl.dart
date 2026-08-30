import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/data/repo/news_repo.dart';

class NewsRepoImpl extends NewsRepo {
  final NewsLocalDataSource newsLocalDataSource;
  final NewsRemoteDataSource newsRemoteDataSource;

  NewsRepoImpl({
    required this.newsLocalDataSource,
    required this.newsRemoteDataSource,
  });
  @override
  Future<List<SourceDM>> loadSources(String category) async {
    final List<ConnectivityResult> connectivityResult = await (Connectivity()
        .checkConnectivity());
    var isOnline =
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile);
    if (isOnline) {
      var sources = await newsRemoteDataSource.loadSources(category);
      newsLocalDataSource.saveSource(category, sources);
      return sources;
    } else {
      return newsLocalDataSource.loadSources(category);
    }
  }
}
