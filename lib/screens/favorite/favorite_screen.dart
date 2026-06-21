import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/article_model.dart';
import '../../models/favorite_model.dart';
import '../../services/favorite_service.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/news_card.dart';
import '../home/detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  void _openDetail(BuildContext context, FavoriteModel favorite) {
    final article = ArticleModel.fromFavoriteMap(favorite.toArticleMap());
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(article: article),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = FavoriteService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite'),
      ),
      body: StreamBuilder<List<FavoriteModel>>(
        stream: service.streamFavorites(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  snapshot.error.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.muted),
                ),
              ),
            );
          }

          final favorites = snapshot.data ?? [];
          if (favorites.isEmpty) {
            return const EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'Belum Ada Favorite',
              message: 'Tekan ikon hati di halaman detail artikel untuk menyimpan berita.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final favorite = favorites[index];
              final article = ArticleModel.fromFavoriteMap(favorite.toArticleMap());
              return NewsCard(
                article: article,
                onTap: () => _openDetail(context, favorite),
              );
            },
          );
        },
      ),
    );
  }
}
