import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/article_model.dart';
import '../models/favorite_model.dart';

class FavoriteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Pengguna belum login.');
    }
    return user.uid;
  }

  String _favoriteDocId(String articleId) => '${_uid}_$articleId';

  Stream<bool> isFavoriteStream(String articleId) {
    return _firestore
        .collection('favorites')
        .doc(_favoriteDocId(articleId))
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }

  Stream<List<FavoriteModel>> streamFavorites() {
    return _firestore
        .collection('favorites')
        .where('userId', isEqualTo: _uid)
        .snapshots()
        .map((snapshot) {
      final items = snapshot.docs
          .map((doc) => FavoriteModel.fromFirestore(doc))
          .toList();
      items.sort((a, b) {
        final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bDate.compareTo(aDate);
      });
      return items;
    });
  }

  Future<void> addFavorite(ArticleModel article) async {
    await _firestore.collection('favorites').doc(_favoriteDocId(article.id)).set({
      ...article.toMap(),
      'userId': _uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavorite(String articleId) async {
    await _firestore.collection('favorites').doc(_favoriteDocId(articleId)).delete();
  }

  Future<void> toggleFavorite(ArticleModel article, bool currentState) async {
    if (currentState) {
      await removeFavorite(article.id);
    } else {
      await addFavorite(article);
    }
  }
}
