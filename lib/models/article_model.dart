class ArticleModel {
  final String id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final DateTime? publishedAt;
  final DateTime? updatedAt;
  final bool featured;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    this.publishedAt,
    this.updatedAt,
    this.featured = false,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? 'Tanpa Judul').toString(),
      url: (json['url'] ?? '').toString(),
      imageUrl: (json['image_url'] ?? '').toString(),
      newsSite: (json['news_site'] ?? 'Unknown Media').toString(),
      summary: (json['summary'] ?? 'Ringkasan belum tersedia.').toString(),
      publishedAt: DateTime.tryParse((json['published_at'] ?? '').toString()),
      updatedAt: DateTime.tryParse((json['updated_at'] ?? '').toString()),
      featured: json['featured'] == true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'articleId': id,
      'title': title,
      'url': url,
      'imageUrl': imageUrl,
      'newsSite': newsSite,
      'summary': summary,
      'publishedAt': publishedAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'featured': featured,
    };
  }

  factory ArticleModel.fromFavoriteMap(Map<String, dynamic> map) {
    return ArticleModel(
      id: (map['articleId'] ?? '').toString(),
      title: (map['title'] ?? 'Tanpa Judul').toString(),
      url: (map['url'] ?? '').toString(),
      imageUrl: (map['imageUrl'] ?? '').toString(),
      newsSite: (map['newsSite'] ?? 'Unknown Media').toString(),
      summary: (map['summary'] ?? 'Ringkasan belum tersedia.').toString(),
      publishedAt: DateTime.tryParse((map['publishedAt'] ?? '').toString()),
      updatedAt: DateTime.tryParse((map['updatedAt'] ?? '').toString()),
      featured: map['featured'] == true,
    );
  }
}
