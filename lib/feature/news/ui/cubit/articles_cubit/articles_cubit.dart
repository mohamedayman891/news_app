import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/use_case/load_articles_use_case.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_state.dart';

class ArticlesCubit extends Cubit<ArticlesState> {
  ArticlesCubit({required this.loadArticlesUseCase}) : super(ArticlesInitial());
  final LoadArticlesUseCase loadArticlesUseCase;
  final List<Article> articles = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;

  Future<void> loadArticles(String sourceId) async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    if (page == 1) emit(ArticlesLoading());
    try {
      var newArticles = await loadArticlesUseCase.call(sourceId, page);
      if (newArticles.length < 10) hasMore = false;
      articles.addAll(newArticles);
      page++;
      emit(ArticlesSuccess(articles: List.of(articles)));
    } catch (e) {
      emit(ArticlesFailure(errorMessage: e.toString()));
    } finally {
      isLoading = false;
    }
  }

  void reset() {
    articles.clear();
    page = 1;
    hasMore = true;
  }
}
