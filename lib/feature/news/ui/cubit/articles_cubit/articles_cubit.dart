import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/use_case/load_article_use_case.dart';
import 'package:news_app/feature/news/ui/cubit/articles_cubit/articles_state.dart';

class ArticlesCubit extends Cubit<ArticlesState> {
  final LoadArticleUseCase loadArticleUseCase;
  ArticlesCubit({required this.loadArticleUseCase}) : super(ArticlesInitial());

  final List<Article> articles = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;

  Future<void> loadArticles(String sourceId) async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    if (page == 1) emit(ArticlesLoading());
    try {
      var newArticles = await loadArticleUseCase.call(sourceId, page);
      if (newArticles.length < 10) hasMore = false;
      articles.addAll(newArticles);
      page++;
      emit(ArticlesSuccess(List.of(articles)));
    } catch (e) {
      emit(ArticlesFailure(e.toString()));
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
