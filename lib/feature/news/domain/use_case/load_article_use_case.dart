import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';

class LoadArticleUseCase {
  final NewsRepo newsRepo;

  LoadArticleUseCase({required this.newsRepo});
  Future<List<Article>> call(String sourceId, int page) {
    return newsRepo.loadArticles(sourceId, page);
  }
}
