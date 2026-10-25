import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';

class ArticleDMAdapter extends TypeAdapter<ArticleDM> {
  @override
  ArticleDM read(BinaryReader reader) {
    return ArticleDM.fromJson(reader.read());
  }

  @override
  int get typeId => 2;

  @override
  void write(BinaryWriter writer, ArticleDM obj) {
    writer.write(obj.toJson());
  }
}
