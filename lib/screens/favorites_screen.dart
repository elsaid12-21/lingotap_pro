import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/vocab_data.dart';
import '../widgets/vocab_tile.dart';
import '../providers/favorites_provider.dart';
import '../providers/audio_provider.dart';
import 'vocab_detail_sheet.dart';

/// Screen displaying all favorited vocabulary items
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favorites, child) {
          final favoriteItems = VocabData.allItems
              .where((item) => favorites.isFavorite(item.id))
              .toList();

          if (favoriteItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the heart icon on any vocabulary item to add it to favorites',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: favoriteItems.length,
            itemBuilder: (context, index) {
              final item = favoriteItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: VocabTile(
                  item: item,
                  onTap: () {
                    // Play audio first
                    final audioProvider = Provider.of<AudioProvider>(context, listen: false);
                    audioProvider.playAsset(item.audioAsset, context);
                    // Then show detail sheet
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => VocabDetailSheet(item: item),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

