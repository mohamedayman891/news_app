import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';

class ArticlesMapper {
  Article toArticle(ArticleDM article) => Article(
    source: article.source == null
        ? null
        : Source(
            id: article.source!.id ?? "",
            name: article.source!.name ?? "",
          ),
    author: article.author ?? "",
    title: article.title ?? "",
    description: article.description ?? "",
    url: article.url ?? "",
    urlToImage: article.urlToImage ?? "",
    publishedAt: article.publishedAt ?? "",
    content: article.content ?? "",
  );

  List<Article> toArticles(List<ArticleDM> articles) =>
      articles.map(toArticle).toList();
}
