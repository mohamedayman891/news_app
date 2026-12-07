import 'package:news_app/feature/news/domain/entities/article.dart';

abstract class SearchArticleState {}

class SearchArticleInitial extends SearchArticleState {}

class SearchArticleLoading extends SearchArticleState {}

class SearchArticleSuccess extends SearchArticleState {
  final List<Article> articles;

  SearchArticleSuccess({required this.articles});
}

class SearchArticleFailure extends SearchArticleState {
  final String errorMessage;

  SearchArticleFailure({required this.errorMessage});
}
