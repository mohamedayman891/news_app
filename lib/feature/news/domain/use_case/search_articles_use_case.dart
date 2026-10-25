import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/repo/news_repo.dart';

class SearchArticlesUseCase {
  final NewsRepo newsRepo;

  SearchArticlesUseCase({required this.newsRepo});

  Future<List<Article>> call(String query) => newsRepo.searchArticles(query);
}
