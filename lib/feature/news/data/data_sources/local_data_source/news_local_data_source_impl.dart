import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';

class NewsLocalDataSourceImpl extends NewsLocalDataSource {
  static const boxName = 'news';
  String articlesKey(String sourceId, int page) => 'articles:$sourceId:$page';

  @override
  Future<List<SourceDM>> loadSources(String category) async {
    var box = await Hive.openBox(boxName);
    var data = box.get(category);
    // for avoid cast
    if (data is! List) return [];
    var sources = <SourceDM>[];
    for (var source in data) {
      if (source is SourceDM) {
        sources.add(source);
      } else if (source is Map) {
        sources.add(SourceDM.fromJson(Map<dynamic, dynamic>.from(source)));
      }
    }
    return sources;
  }

  @override
  Future<void> saveSource(String category, List<SourceDM> sources) async {
    var box = await Hive.openBox(boxName);
    await box.put(category, sources);
  }

  @override
  Future<List<ArticleDM>> loadArticles(String sourceId, int page) async {
    var box = await Hive.openBox(boxName);
    var data = box.get(articlesKey(sourceId, page));
    // for avoid cast
    if (data is! List) return [];
    var articles = <ArticleDM>[];
    for (var article in data) {
      if (article is ArticleDM) {
        articles.add(article);
      } else if (article is Map) {
        articles.add(ArticleDM.fromJson(Map<dynamic, dynamic>.from(article)));
      }
    }
    return articles;
  }

  @override
  Future<void> saveArticles(
    String sourceId,
    int page,
    List<ArticleDM> articles,
  ) async {
    var box = await Hive.openBox(boxName);
    await box.put(articlesKey(sourceId, page), articles);
  }
}
