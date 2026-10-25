import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';

abstract class NewsLocalDataSource {
  Future<List<SourceDM>> loadSources(String category);
  Future<void> saveSource(String category, List<SourceDM> sources);
  Future<List<ArticleDM>> loadArticles(String sourceId, int page);
  Future<void> saveArticles(
    String sourceId,
    int page,
    List<ArticleDM> articles,
  );
}
