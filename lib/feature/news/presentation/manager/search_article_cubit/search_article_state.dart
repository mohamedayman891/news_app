import 'package:news_app/feature/news/data/model/article_response.dart';

abstract class SearchArticleState {}

class SearchArticleInitial extends SearchArticleState {}

class SearchArticleLoading extends SearchArticleState {}

class SearchArticleEmpty extends SearchArticleState {}

class SearchArticleSuccess extends SearchArticleState {
  final List<ArticleDM> articles;
  SearchArticleSuccess(this.articles);
}

class SearchArticleFailure extends SearchArticleState {
  final String errorMessage;
  SearchArticleFailure(this.errorMessage);
}
