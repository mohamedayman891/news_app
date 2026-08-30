import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/feature/news/presentation/manager/articles_cubit/articles_state.dart';

class ArticlesCubit extends Cubit<ArticlesState> {
  final ApiManager apiManager;
  int page = 1;
  final int pageSize = 20;

  ArticlesCubit(this.apiManager) : super(ArticlesInitial());

  Future<void> loadArticles(String sourseId) async {
    if (state is ArticlesLoading) return;
    emit(ArticlesLoading());
    try {
      page = 1;
      var articles = await apiManager.loadArticles(
        sourceId: sourseId,
        page: page,
        pageSize: pageSize,
      );
      emit(
        ArticlesSuccess(
          articles: articles,
          hasReachedMax: articles.length < pageSize,
        ),
      );
    } catch (e) {
      emit(ArticlesFailure(e.toString()));
    }
  }

  Future<void> loadMoreArticles(String sourseId) async {
    if (state is ArticlesSuccess) {
      var currentState = state as ArticlesSuccess;
      if (currentState.hasReachedMax) return;

      try {
        var nextPage = page + 1;
        var newArticles = await apiManager.loadArticles(
          sourceId: sourseId,
          page: page,
          pageSize: pageSize,
        );
        if (newArticles.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(
            ArticlesSuccess(
              articles: List.from(currentState.articles)..addAll(newArticles),
              hasReachedMax: newArticles.length < pageSize,
            ),
          );
        }
        page = nextPage;
      } catch (e) {
        emit(ArticlesFailure(e.toString()));
      }
    }
  }
}

//////////// second solution ////////////
// class NewsCubit extends Cubit<NewsState> {
//   final ApiManager apiManager;

//   NewsCubit(this.apiManager) : super(NewsInitial());
//   Future<void> loadArticles({
//     required int pageSize,
//     required int page,
//     required String sourceId,
//   }) async {
//     emit(NewsLoading());
//     if (page == 1) {
//       emit(ArticlesLoading());
//     } else {
//       emit(ArticlesPaginationLoading());
//     }
//     try {
//       var articles = await apiManager.loadArticles(
//         sourceId: sourceId,
//         page: page,
//         pageSize: pageSize,
//       );
//       emit(ArticlesSuccess(articles));
//     } catch (e) {
//       if (page == 1) {
//         emit(ArticlesFailure(e.toString()));
//       } else {
//         emit(ArticlesPaginationFailure(e.toString()));
//       }
//     }
//   }
// }
