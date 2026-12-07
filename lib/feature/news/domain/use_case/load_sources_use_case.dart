import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';

class LoadSourcesUseCase {
  final NewsRepo newsRepo;

  LoadSourcesUseCase({required this.newsRepo});
  Future<List<Source>> call(String category) {
    return newsRepo.loadSources(category);
  }
}
