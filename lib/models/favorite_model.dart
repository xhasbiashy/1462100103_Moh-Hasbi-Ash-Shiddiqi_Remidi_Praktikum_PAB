import 'package:cloud_firestore/cloud_firestore.dart';

class FavoriteModel {
  final String docId;
  final String articleId;
  final String title;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String url;
  final String userId;
  final DateTime? createdAt;

  const FavoriteModel({
    required this.docId,
    required this.articleId,
    required this.title,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.url,
    required this.userId,
    this.createdAt,
  });

  factory FavoriteModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return FavoriteModel(
      docId: doc.id,
      articleId: (data['articleId'] ?? '').toString(),
      title: (data['title'] ?? 'Tanpa Judul').toString(),
      imageUrl: (data['imageUrl'] ?? '').toString(),
      newsSite: (data['newsSite'] ?? 'Unknown Media').toString(),
      summary: (data['summary'] ?? 'Ringkasan belum tersedia.').toString(),
      url: (data['url'] ?? '').toString(),
      userId: (data['userId'] ?? '').toString(),
      createdAt: data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toArticleMap() {
    return {
      'articleId': articleId,
      'title': title,
      'imageUrl': imageUrl,
      'newsSite': newsSite,
      'summary': summary,
      'url': url,
    };
  }
}
