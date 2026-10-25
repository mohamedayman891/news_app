import 'package:news_app/core/api/api_manager.dart';
import 'package:news_app/feature/news/data/data_sources/remote_data_source/news_remote_data_source.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';

class NewsRemoteDataSourceImpl extends NewsRemoteDataSource {
  final ApiManager apiManager;

  NewsRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<List<SourceDM>> loadSources(String category) {
    return apiManager.loadSources(category: category);
  }

  @override
  Future<List<ArticleDM>> loadArticles(String sourceId, int page) {
    return apiManager.loadArticles(sourceId: sourceId, page: page);
  }

  @override
  Future<List<ArticleDM>> searchArticles(String query) {
    return apiManager.searchArticles(query: query);
  }
}
