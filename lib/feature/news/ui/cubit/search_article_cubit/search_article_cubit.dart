import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/use_case/search_articles_use_case.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_state.dart';

class SearchArticleCubit extends Cubit<SearchArticleState> {
  final SearchArticlesUseCase searchArticlesUseCase;
  SearchArticleCubit({required this.searchArticlesUseCase})
    : super(SearchArticleInitial());

  Timer? debounce;
  String _query = '';
  List<Article> initialArticles = [];

  void loadInitialArticles(List<Article> articles) {
    debounce?.cancel();
    _query = '';
    initialArticles = List.of(articles);
    emit(SearchArticleSuccess(articles: initialArticles));
  }

  void onQueryChanged(String value) {
    debounce?.cancel();
    final query = value.trim();
    if (query.isEmpty) {
      clearSearch();
      return;
    }
    _query = query;
    debounce = Timer(
      const Duration(milliseconds: 500),
      () => searchArticle(query),
    );
  }

  Future<void> searchArticle(String query) async {
    _query = query;
    emit(SearchArticleLoading());
    try {
      var articles = await searchArticlesUseCase.call(query);
      if (query != _query) return;
      emit(SearchArticleSuccess(articles: articles));
    } catch (e) {
      if (query != _query) return;
      emit(SearchArticleFailure(errorMessage: e.toString()));
    }
  }

  void clearSearch() {
    debounce?.cancel();
    _query = '';
    emit(SearchArticleSuccess(articles: List.of(initialArticles)));
  }

  @override
  Future<void> close() {
    debounce?.cancel();
    return super.close();
  }
}
