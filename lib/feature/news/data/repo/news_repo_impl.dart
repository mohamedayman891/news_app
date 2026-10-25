import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/data/mappers/sources_mapper.dart';
import 'package:news_app/feature/news/data/mappers/articles_mapper.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';

class NewsRepoImpl extends NewsRepo {
  final NewsLocalDataSource newsLocalDataSource;
  final NewsRemoteDataSource newsRemoteDataSource;
  final SourcesMapper sourcesMapper;
  final ArticlesMapper articlesMapper;
  final Connectivity connectivity;
  NewsRepoImpl({
    required this.newsLocalDataSource,
    required this.newsRemoteDataSource,
    required this.sourcesMapper,
    required this.articlesMapper,
    required this.connectivity,
  });
  @override
  Future<List<Source>> loadSources(String category) async {
    final List<ConnectivityResult> connectivityResult = await (connectivity
        .checkConnectivity());
    final isOnline =
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.ethernet);
    if (isOnline) {
      List<SourceDM> sources = await newsRemoteDataSource.loadSources(category);
      await newsLocalDataSource.saveSource(category, sources);
      return sourcesMapper.toSources(sources);
    } else {
      List<SourceDM> sources = await newsLocalDataSource.loadSources(category);
      return sourcesMapper.toSources(sources);
    }
  }

  @override
  Future<List<Article>> loadArticles(String sourceId, int page) async {
    final connectivityResult = await connectivity.checkConnectivity();
    final isOnline =
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.ethernet);
    if (isOnline) {
      List<ArticleDM> articles = await newsRemoteDataSource.loadArticles(
        sourceId,
        page,
      );
      await newsLocalDataSource.saveArticles(sourceId, page, articles);
      return articlesMapper.toArticles(articles);
    } else {
      List<ArticleDM> articles = await newsLocalDataSource.loadArticles(
        sourceId,
        page,
      );
      return articlesMapper.toArticles(articles);
    }
  }

  @override
  Future<List<Article>> searchArticles(String query) async {
    var articles = await newsRemoteDataSource.searchArticles(query);
    return articlesMapper.toArticles(articles);
  }
}
