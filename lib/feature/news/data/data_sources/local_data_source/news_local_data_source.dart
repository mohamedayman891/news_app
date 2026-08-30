import 'package:news_app/feature/news/data/model/sources_response.dart';

abstract class NewsLocalDataSource {
  Future<List<SourceDM>> loadSources(String category);
  Future<void> saveSource(String category, List<SourceDM> sources);
}
