import 'package:news_app/feature/news/data/model/article_response.dart';

abstract class ArticlesState {}

class ArticlesInitial extends ArticlesState {}

class ArticlesLoading extends ArticlesState {}

class ArticlesSuccess extends ArticlesState {
  final List<ArticleDM> articles;
  final bool hasReachedMax;

  ArticlesSuccess({required this.articles, required this.hasReachedMax});

  ArticlesSuccess copyWith({List<ArticleDM>? articles, bool? hasReachedMax}) {
    return ArticlesSuccess(
      articles: articles ?? this.articles,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

class ArticlesFailure extends ArticlesState {
  final String errorMessage;

  ArticlesFailure(this.errorMessage);
}

//////////// second solution ////////////
// abstract class ArticlesState {}

// class ArticlesInitial extends ArticlesState {}

// class ArticlesLoading extends ArticlesState {}

// class ArticlesPaginationLoading extends ArticlesState {}

// class ArticlesFailure extends ArticlesState {
//   final String errorMessage;

//   ArticlesFailure(this.errorMessage);
// }

// class ArticlesPaginationFailure extends ArticlesState {
//   final String errorMessage;

//   ArticlesPaginationFailure(this.errorMessage);
// }

// class ArticlesSuccess extends ArticlesState {
//   final List<ArticleDM> articles;

//   ArticlesSuccess(this.articles);
// }
