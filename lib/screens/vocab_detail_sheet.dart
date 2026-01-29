import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/vocab_item.dart';
import '../providers/audio_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/favorites_provider.dart';

/// Bottom sheet for displaying vocabulary item details
class VocabDetailSheet extends StatelessWidget {
  final VocabItem item;

  const VocabDetailSheet({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Image
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  item.imageAsset,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.image_not_supported,
                      size: 48,
                      color: theme.colorScheme.onSurfaceVariant,
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Word/Phrase
          Text(
            item.nameEn,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.nameAr,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          // Example sentences
          Text(
            'Example:',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.exampleEn,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            item.exampleAr,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: Consumer<AudioProvider>(
                  builder: (context, audio, child) {
                    final isPlaying = audio.currentPlayingAsset == item.audioAsset && audio.isPlaying;
                    
                    return ElevatedButton.icon(
                      onPressed: isPlaying
                          ? () => audio.stop()
                          : () => audio.playAsset(item.audioAsset, context),
                      icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                      label: Text(isPlaying ? 'Stop' : 'Play'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Consumer<ProgressProvider>(
                  builder: (context, progress, child) {
                    final isLearned = progress.isLearned(item.id);
                    
                    return OutlinedButton.icon(
                      onPressed: () {
                        if (isLearned) {
                          progress.unmarkAsLearned(item.id);
                        } else {
                          progress.markAsLearned(item.id);
                        }
                      },
                      icon: Icon(isLearned ? Icons.check_circle : Icons.check_circle_outline),
                      label: Text(isLearned ? 'Learned' : 'Mark as Learned'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Consumer<FavoritesProvider>(
                  builder: (context, favorites, child) {
                    final isFavorite = favorites.isFavorite(item.id);
                    
                    return OutlinedButton.icon(
                      onPressed: () => favorites.toggleFavorite(item.id),
                      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                      label: Text(isFavorite ? 'Favorited' : 'Favorite'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}

