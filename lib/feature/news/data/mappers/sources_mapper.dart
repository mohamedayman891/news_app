import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';

class SourcesMapper {
  Source toSource(SourceDM sourceDM) =>
      Source(id: sourceDM.id ?? "", name: sourceDM.name ?? "");
  List<Source> toSources(List<SourceDM> sources) =>
      sources.map(toSource).toList();
}
