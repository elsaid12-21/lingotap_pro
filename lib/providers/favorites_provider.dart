import 'package:flutter/foundation.dart';
import '../services/storage_service.dart';

/// Provider for managing favorites
class FavoritesProvider extends ChangeNotifier {
  Set<String> _favorites = {};
  bool _isInitialized = false;

  Set<String> get favorites => _favorites;
  bool get isInitialized => _isInitialized;

  /// Initialize favorites from storage
  Future<void> initialize() async {
    if (_isInitialized) return;

    _favorites = await StorageService.getFavorites();
    _isInitialized = true;
    notifyListeners();
  }

  /// Toggle favorite status
  Future<void> toggleFavorite(String itemId) async {
    if (_favorites.contains(itemId)) {
      _favorites.remove(itemId);
    } else {
      _favorites.add(itemId);
    }
    await StorageService.setFavorites(_favorites);
    notifyListeners();
  }

  /// Check if item is favorited
  bool isFavorite(String itemId) {
    return _favorites.contains(itemId);
  }
}

