import 'package:news_app/feature/news/data/model/sources_response.dart';

abstract class NewsRepo {
  Future<List<SourceDM>> loadSources(String category);
}
