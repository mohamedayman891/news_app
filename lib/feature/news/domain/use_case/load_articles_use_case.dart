import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';

class LoadArticlesUseCase {
  final NewsRepo newsRepo;

  LoadArticlesUseCase({required this.newsRepo});
  Future<List<Article>> call(String sourceId, int page) {
    return newsRepo.loadArticles(sourceId, page);
  }
}
