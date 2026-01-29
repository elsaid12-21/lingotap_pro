import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/enums.dart';
import '../providers/settings_provider.dart';

/// Segmented control for language display mode
class SegmentedLanguageToggle extends StatelessWidget {
  const SegmentedLanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return SegmentedButton<LanguageMode>(
          segments: const [
            ButtonSegment<LanguageMode>(
              value: LanguageMode.englishOnly,
              label: Text('EN'),
            ),
            ButtonSegment<LanguageMode>(
              value: LanguageMode.arabicOnly,
              label: Text('AR'),
            ),
            ButtonSegment<LanguageMode>(
              value: LanguageMode.both,
              label: Text('Both'),
            ),
          ],
          selected: {settings.languageMode},
          onSelectionChanged: (Set<LanguageMode> newSelection) {
            settings.setLanguageMode(newSelection.first);
          },
        );
      },
    );
  }
}

