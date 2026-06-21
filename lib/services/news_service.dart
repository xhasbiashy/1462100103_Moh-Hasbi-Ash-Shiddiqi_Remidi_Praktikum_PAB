import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/article_model.dart';

class NewsService {
  static const String _baseUrl =
      'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<ArticleModel>> fetchArticles() async {
    final uri = Uri.parse(_baseUrl);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat berita. Status: ${response.statusCode}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic> results = data['results'] as List<dynamic>? ?? [];
    return results
        .map((item) => ArticleModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
