import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/vocab_item.dart';
import '../models/enums.dart';
import '../providers/settings_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/audio_provider.dart';

/// Tile widget for displaying a vocabulary item
class VocabTile extends StatelessWidget {
  final VocabItem item;
  final VoidCallback onTap;

  const VocabTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Consumer3<SettingsProvider, ProgressProvider, FavoritesProvider>(
      builder: (context, settings, progress, favorites, child) {
        final isLearned = progress.isLearned(item.id);
        final isFavorite = favorites.isFavorite(item.id);
        final displayName = item.getDisplayName(settings.languageMode);
        
        return Consumer<AudioProvider>(
          builder: (context, audio, child) {
            final isPlaying = audio.currentPlayingAsset == item.audioAsset && audio.isPlaying;

            return Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      // Image or placeholder
                      _buildImage(context, theme),
                      const SizedBox(width: 12),
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (settings.languageMode == LanguageMode.both)
                              const SizedBox(height: 4),
                            if (settings.languageMode == LanguageMode.both)
                              Text(
                                item.nameAr,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                      // Indicators
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isPlaying)
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    theme.colorScheme.primary,
                                  ),
                                ),
                              ),
                            ),
                          if (isLearned)
                            Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                              size: 20,
                            ),
                          if (isFavorite)
                            Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 20,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildImage(BuildContext context, ThemeData theme) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          item.imageAsset,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            // Fallback icon if image is missing
            return Icon(
              _getFallbackIcon(),
              color: theme.colorScheme.onSurfaceVariant,
              size: 32,
            );
          },
        ),
      ),
    );
  }

  IconData _getFallbackIcon() {
    switch (item.categoryId) {
      case 'animals':
        return Icons.pets;
      case 'food':
        return Icons.restaurant;
      case 'colors':
        return Icons.palette;
      case 'phrases':
        return Icons.chat_bubble_outline;
      default:
        return Icons.help_outline;
    }
  }
}

