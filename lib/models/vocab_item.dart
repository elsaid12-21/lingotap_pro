import 'enums.dart';

/// Vocabulary item model containing bilingual content
class VocabItem {
  final String id;
  final String categoryId;
  final String nameEn;
  final String nameAr;
  final String exampleEn;
  final String exampleAr;
  final String imageAsset;
  final String audioAsset;
  final Difficulty difficulty;
  final List<String> tags;

  VocabItem({
    required this.id,
    required this.categoryId,
    required this.nameEn,
    required this.nameAr,
    required this.exampleEn,
    required this.exampleAr,
    required this.imageAsset,
    required this.audioAsset,
    required this.difficulty,
    required this.tags,
  });

  /// Get display name based on language mode
  String getDisplayName(LanguageMode mode) {
    switch (mode) {
      case LanguageMode.englishOnly:
        return nameEn;
      case LanguageMode.arabicOnly:
        return nameAr;
      case LanguageMode.both:
        return '$nameEn / $nameAr';
    }
  }
}

