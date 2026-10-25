import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/use_case/search_articles_use_case.dart';
import 'package:news_app/feature/news/ui/cubit/search_article_cubit/search_article_state.dart';

class SearchArticleCubit extends Cubit<SearchArticleState> {
  final SearchArticlesUseCase searchArticlesUseCase;
  SearchArticleCubit({required this.searchArticlesUseCase})
    : super(SearchArticleInitial());

  Timer? _debounce;
  String _query = '';
  List<Article> _initialArticles = [];

  void loadInitialArticles(List<Article> articles) {
    _debounce?.cancel();
    _query = '';
    _initialArticles = List.of(articles);
    emit(SearchArticleSuccess(_initialArticles));
  }

  void onQueryChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    if (query.isEmpty) {
      clearSearch();
      return;
    }
    _query = query;
    _debounce = Timer(
      const Duration(milliseconds: 500),
      () => searchArticle(query),
    );
  }

  Future<void> searchArticle(String query) async {
    _query = query;
    emit(SearchArticleLoading());
    try {
      final articles = await searchArticlesUseCase.call(query);
      if (query != _query) return;
      emit(SearchArticleSuccess(articles));
    } catch (e) {
      if (query != _query) return;
      emit(SearchArticleFailure(e.toString()));
    }
  }

  void clearSearch() {
    _debounce?.cancel();
    _query = '';
    emit(SearchArticleSuccess(List.of(_initialArticles)));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
