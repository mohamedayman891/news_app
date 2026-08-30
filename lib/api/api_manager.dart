import 'package:dio/dio.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';

class ApiManager {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://newsapi.org"));
  static const apiKey = "32e9a1e01ad3462b87034e30af157e63";
  // static const apiKey = "c0fe0d675e0546d4960bc12ffca4d893"; .div
  static const defaultErrorMessage = "Something went wrong!";

  Future<List<SourceDM>> loadSources(String category) async {
    try {
      Response serverResponse = await dio.get(
        "/v2/top-headlines/sources?apiKey=$apiKey&category=$category",
      );
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var sourcesResponse = SourcesResponse.fromJson(json);
        return sourcesResponse.sources!;
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ArticleDM>> loadArticles({
    required String sourceId,
    required int page,
    required int pageSize,
  }) async {
    try {
      Response serverResponse = await dio.get(
        "/v2/everything",
        queryParameters: {
          "apiKey": apiKey,
          "sources": sourceId,
          'page': page,
          'pageSize': pageSize,
        },
      );
      print(serverResponse);
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var articlesResponse = ArticleResponse.fromJson(json);
        return articlesResponse.articles!;
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ArticleDM>> searchArticles(String query) async {
    try {
      Response serverResponse = await dio.get(
        "/v2/everything",
        queryParameters: {'q': query, 'searchIn': 'title', 'apiKey': apiKey},
      );
      if (serverResponse.statusCode! >= 200 &&
          serverResponse.statusCode! < 300) {
        Map<String, dynamic> json = serverResponse.data;
        var articlesResponse = ArticleResponse.fromJson(json);
        return articlesResponse.articles!;
      }
      throw defaultErrorMessage;
    } catch (e) {
      rethrow;
    }
  }
}
