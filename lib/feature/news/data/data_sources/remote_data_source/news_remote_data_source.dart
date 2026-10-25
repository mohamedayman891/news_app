import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';

abstract class NewsRemoteDataSource {
  Future<List<SourceDM>> loadSources(String category);
  Future<List<ArticleDM>> loadArticles(String sourceId, int page);
  Future<List<ArticleDM>> searchArticles(String query);
}
