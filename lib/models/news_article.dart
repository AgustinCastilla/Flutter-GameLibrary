
class NewsArticle {

  final String title;
  final String? description;
  final String url;
  final String? imageUrl;
  final String? author;
  final String? source;
  final DateTime? publishedAt;

  NewsArticle({
    required this.title,
    this.description,
    required this.url,
    this.imageUrl,
    this.author,
    this.source,
    this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json["title"] ?? "",
      description: json["description"],
      url: json["url"] ?? "",
      imageUrl: json["urlToImage"],
      author: json["author"],
      source: json["source"]?["name"],
      publishedAt: json["publishedAt"] != null
        ? DateTime.tryParse(json["publishedAt"])
        : null,
    );
  }

}