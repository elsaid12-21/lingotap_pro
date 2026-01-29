import 'package:flutter/foundation.dart';
import '../services/storage_service.dart';
import '../data/vocab_data.dart';

/// Provider for tracking learning progress and streak
class ProgressProvider extends ChangeNotifier {
  Set<String> _learnedItems = {};
  int _streak = 0;
  bool _isInitialized = false;

  Set<String> get learnedItems => _learnedItems;
  int get streak => _streak;
  bool get isInitialized => _isInitialized;

  /// Initialize progress from storage
  Future<void> initialize() async {
    if (_isInitialized) return;

    _learnedItems = await StorageService.getLearnedItems();
    _streak = await StorageService.getStreak();
    
    // Update streak based on last open date
    await _updateStreak();
    
    _isInitialized = true;
    notifyListeners();
  }

  /// Update streak based on last open date
  Future<void> _updateStreak() async {
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    
    final lastOpenDate = await StorageService.getLastOpenDate();
    
    if (lastOpenDate == null) {
      // First time opening
      _streak = 1;
      await StorageService.setStreak(_streak);
      await StorageService.setLastOpenDate(todayStr);
    } else {
      final lastDate = DateTime.parse(lastOpenDate);
      final difference = today.difference(lastDate).inDays;
      
      if (difference == 0) {
        // Same day, no change
      } else if (difference == 1) {
        // Consecutive day
        _streak++;
        await StorageService.setStreak(_streak);
        await StorageService.setLastOpenDate(todayStr);
      } else {
        // Missed a day, reset streak
        _streak = 1;
        await StorageService.setStreak(_streak);
        await StorageService.setLastOpenDate(todayStr);
      }
    }
  }

  /// Mark item as learned
  Future<void> markAsLearned(String itemId) async {
    _learnedItems.add(itemId);
    await StorageService.setLearnedItems(_learnedItems);
    notifyListeners();
  }

  /// Unmark item as learned
  Future<void> unmarkAsLearned(String itemId) async {
    _learnedItems.remove(itemId);
    await StorageService.setLearnedItems(_learnedItems);
    notifyListeners();
  }

  /// Check if item is learned
  bool isLearned(String itemId) {
    return _learnedItems.contains(itemId);
  }

  /// Get learned count for a category
  int getLearnedCountForCategory(String categoryId) {
    final categoryItems = VocabData.getItemsByCategory(categoryId);
    return categoryItems.where((item) => _learnedItems.contains(item.id)).length;
  }

  /// Get total items for a category
  int getTotalCountForCategory(String categoryId) {
    return VocabData.getItemsByCategory(categoryId).length;
  }

  /// Get progress percentage for a category
  double getProgressForCategory(String categoryId) {
    final total = getTotalCountForCategory(categoryId);
    if (total == 0) return 0.0;
    return getLearnedCountForCategory(categoryId) / total;
  }

  /// Get overall progress percentage
  double getOverallProgress() {
    final total = VocabData.allItems.length;
    if (total == 0) return 0.0;
    return _learnedItems.length / total;
  }

  /// Reset all progress
  Future<void> resetProgress() async {
    _learnedItems.clear();
    _streak = 0;
    await StorageService.clearProgress();
    await _updateStreak();
    notifyListeners();
  }
}

