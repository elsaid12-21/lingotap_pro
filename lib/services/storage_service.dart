import 'package:shared_preferences/shared_preferences.dart';

/// Service for managing local storage using shared_preferences
class StorageService {
  static const String _keyLanguageMode = 'language_mode';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyLearnedItems = 'learned_items';
  static const String _keyFavorites = 'favorites';
  static const String _keyLastOpenDate = 'last_open_date';
  static const String _keyStreak = 'current_streak';
  static const String _keyBestScores = 'best_scores';

  /// Get language mode preference
  static Future<String?> getLanguageMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLanguageMode);
  }

  /// Save language mode preference
  static Future<void> setLanguageMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguageMode, mode);
  }

  /// Get theme mode preference
  static Future<String?> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyThemeMode);
  }

  /// Save theme mode preference
  static Future<void> setThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyThemeMode, mode);
  }

  /// Get learned items set
  static Future<Set<String>> getLearnedItems() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyLearnedItems) ?? [];
    return list.toSet();
  }

  /// Save learned items set
  static Future<void> setLearnedItems(Set<String> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyLearnedItems, items.toList());
  }

  /// Get favorites set
  static Future<Set<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyFavorites) ?? [];
    return list.toSet();
  }

  /// Save favorites set
  static Future<void> setFavorites(Set<String> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyFavorites, items.toList());
  }

  /// Get last open date
  static Future<String?> getLastOpenDate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLastOpenDate);
  }

  /// Save last open date
  static Future<void> setLastOpenDate(String date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastOpenDate, date);
  }

  /// Get current streak
  static Future<int> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyStreak) ?? 0;
  }

  /// Save current streak
  static Future<void> setStreak(int streak) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyStreak, streak);
  }

  /// Get best scores map (categoryId -> score)
  static Future<Map<String, int>> getBestScores() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith('$_keyBestScores.'));
    final Map<String, int> scores = {};
    for (final key in keys) {
      final categoryId = key.replaceFirst('$_keyBestScores.', '');
      scores[categoryId] = prefs.getInt(key) ?? 0;
    }
    return scores;
  }

  /// Save best score for a category
  static Future<void> setBestScore(String categoryId, int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_keyBestScores.$categoryId', score);
  }

  /// Clear all progress data
  static Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLearnedItems);
    await prefs.remove(_keyFavorites);
    await prefs.remove(_keyStreak);
    await prefs.remove(_keyLastOpenDate);
    final keys = prefs.getKeys().where((k) => k.startsWith('$_keyBestScores.'));
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}

