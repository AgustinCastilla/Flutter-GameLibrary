import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:parcial_1/models/news_article.dart';

class NewsApiService {
NewsApiService._();

  static final NewsApiService instance = NewsApiService._();

  static const String _baseUrl = "https://newsapi.org/v2";

  late final String _apiKey;

  bool _initialized = false;

  void initialize({
    required String apiKey,
  }) {
    _apiKey = apiKey;
    _initialized = true;
  }

  void _checkInitialized() {
    if (!_initialized) {
      throw Exception(
        "NewsApiService no fue inicializado. "
        "Llamá initialize(apiKey: ...).",
      );
    }
  }

  Future<List<NewsArticle>> getNews({
    String query = "videogames OR gaming OR PlayStation OR Xbox OR Nintendo OR Steam",
    String language = "en",
    int page = 1,
    int pageSize = 20,
    String sortBy = "publishedAt",
  }) async {

  _checkInitialized();

  final uri = Uri.https(
    "newsapi.org",
    "/v2/everything",
    {
      "q": query,
      "language": language,
      "sortBy": sortBy,
      "page": "$page",
      "pageSize": "$pageSize",
    },
  );

  final response = await http.get(
    uri,
    headers: {
      "X-Api-Key": _apiKey,
    },
  );

  if (response.statusCode != 200) {
    throw Exception(response.body);
  }

  final json = jsonDecode(response.body);

  print("Status: ${response.statusCode}");
  print("Headers: ${response.headers}");
  print("Body: ${response.body}");

  return (json["articles"] as List)
    .map((e) => NewsArticle.fromJson(e))
    .toList();
}

  Future<List<NewsArticle>> searchNews(String query) async {
    _checkInitialized();

    final uri = Uri.parse(
      "$_baseUrl/everything"
      "?q=${Uri.encodeQueryComponent(query)}"
      "&sortBy=publishedAt",
    );

    final response = await http.get(
      uri,
      headers: {
        "X-Api-Key": _apiKey,
      },
    );

    if (response.statusCode != 200) {
      throw Exception(response.body);
    }

    final json = jsonDecode(response.body);

    return (json["articles"] as List)
      .map((e) => NewsArticle.fromJson(e))
      .toList();
  }

}