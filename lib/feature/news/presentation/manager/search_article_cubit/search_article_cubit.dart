import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/presentation/manager/search_article_cubit/search_article_state.dart';

class SearchArticleCubit extends Cubit<SearchArticleState> {
  SearchArticleCubit() : super(SearchArticleInitial());
  Timer? debounce;
  List<ArticleDM> allArticles = [];

  void loadArticles(List<ArticleDM> articles) {
    allArticles = List.from(articles);
    emit(SearchArticleSuccess(allArticles));
  }

  void searchArticles(String query) {
    debounce?.cancel();
    var searchQuery = query.trim().toLowerCase();
    if (searchQuery.isEmpty) {
      emit(SearchArticleSuccess(allArticles));
      return;
    }
    debounce = Timer(const Duration(milliseconds: 200), () {
      emit(SearchArticleLoading());
      var results = allArticles.where((article) {
        var title = article.title?.toLowerCase() ?? '';
        return title.contains(searchQuery);
      }).toList();
      if (results.isEmpty) {
        emit(SearchArticleEmpty());
      } else {
        emit(SearchArticleSuccess(results));
      }
    });
  }

  void clearSearch() {
    debounce?.cancel();
    emit(SearchArticleSuccess(allArticles));
  }

  @override
  Future<void> close() {
    debounce?.cancel();

    return super.close();
  }
}
