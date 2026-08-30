import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/feature/news/data/data_sources/local_data_source/news_local_data_source.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';

class NewsLocalDataSourceImpl extends NewsLocalDataSource {
  @override
  Future<List<SourceDM>> loadSources(String category) async {
    var box = await Hive.openBox("news");
    var sources = box.get(category) as List<SourceDM>?;
    return sources ?? [];
  }

  @override
  Future<void> saveSource(String category, List<SourceDM> sources) async {
    var box = await Hive.openBox("news");
    box.put(category, sources);
  }
}
