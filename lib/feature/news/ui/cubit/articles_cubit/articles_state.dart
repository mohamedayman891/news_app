import 'package:news_app/feature/news/domain/entities/article.dart';

abstract class ArticlesState {}

class ArticlesInitial extends ArticlesState {}

class ArticlesLoading extends ArticlesState {}

class ArticlesFailure extends ArticlesState {
  final String errorMessage;

  ArticlesFailure(this.errorMessage);
}

class ArticlesSuccess extends ArticlesState {
  final List<Article> articles;

  ArticlesSuccess(this.articles);
}
