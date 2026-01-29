import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../models/enums.dart';
import '../services/storage_service.dart';

/// Provider for app settings (theme and language mode)
class SettingsProvider extends ChangeNotifier {
  LanguageMode _languageMode = LanguageMode.both;
  AppThemeMode _themeMode = AppThemeMode.system;
  bool _isInitialized = false;

  LanguageMode get languageMode => _languageMode;
  AppThemeMode get themeMode => _themeMode;
  bool get isInitialized => _isInitialized;

  /// Initialize settings from storage
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Load language mode
    final langModeStr = await StorageService.getLanguageMode();
    if (langModeStr != null) {
      _languageMode = LanguageMode.values.firstWhere(
        (e) => e.toString() == 'LanguageMode.$langModeStr',
        orElse: () => LanguageMode.both,
      );
    }

    // Load theme mode
    final themeModeStr = await StorageService.getThemeMode();
    if (themeModeStr != null) {
      _themeMode = AppThemeMode.values.firstWhere(
        (e) => e.toString() == 'AppThemeMode.$themeModeStr',
        orElse: () => AppThemeMode.system,
      );
    }

    _isInitialized = true;
    notifyListeners();
  }

  /// Set language mode
  Future<void> setLanguageMode(LanguageMode mode) async {
    _languageMode = mode;
    await StorageService.setLanguageMode(
      mode.toString().split('.').last,
    );
    notifyListeners();
  }

  /// Set theme mode
  Future<void> setThemeMode(AppThemeMode mode) async {
    _themeMode = mode;
    await StorageService.setThemeMode(
      mode.toString().split('.').last,
    );
    notifyListeners();
  }

  /// Get ThemeMode for MaterialApp
  ThemeMode getMaterialThemeMode() {
    switch (_themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }
}

