import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';

abstract class NewsRepo {
  Future<List<Source>> loadSources(String category);
  Future<List<Article>> loadArticles(String sourceId, int page);
  Future<List<Article>> searchArticles(String query);
}
