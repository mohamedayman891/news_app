import 'package:dio/dio.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiManager {
  static const int pageSize = 20;
  final Dio dio = Dio(BaseOptions(baseUrl: "https://newsapi.org"));
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static const defaultErrorMessage = "Something went wrong!";

  Future<List<SourceDM>> loadSources({required String category}) async {
    try {
      Response serverResponse = await dio.get(
        "/v2/top-headlines/sources?apiKey=$apiKey&category=$category",
      );
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var sourcesResponse = SourcesResponse.fromJson(json);
        return sourcesResponse.sources ?? [];
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ArticleDM>> loadArticles({
    required String sourceId,
    required int page,
  }) async {
    try {
      var serverResponse = await dio.get(
        "/v2/everything",
        queryParameters: {
          "apiKey": apiKey,
          "sources": sourceId,
          'page': page,
          'pageSize': "10",
        },
      );
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var articlesResponse = ArticleResponse.fromJson(json);
        return articlesResponse.articles ?? [];
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ArticleDM>> searchArticles({required String query}) async {
    try {
      var serverResponse = await dio.get(
        "/v2/everything",
        queryParameters: {'q': query, 'searchIn': 'title', 'apiKey': apiKey},
      );
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var articlesResponse = ArticleResponse.fromJson(json);
        return articlesResponse.articles ?? [];
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }
}
