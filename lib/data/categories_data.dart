import '../models/category.dart';

/// Hardcoded categories data
class CategoriesData {
  static final List<Category> categories = [
    Category(
      id: 'animals',
      name: 'Animals',
      iconAsset: 'assets/images/animals/category_icon.png',
      description: 'Learn animal names in English and Arabic',
    ),
    Category(
      id: 'food',
      name: 'Food',
      iconAsset: 'assets/images/food/category_icon.png',
      description: 'Discover food vocabulary',
    ),
    Category(
      id: 'colors',
      name: 'Colors',
      iconAsset: 'assets/images/colors/category_icon.png',
      description: 'Learn color names',
    ),
    Category(
      id: 'phrases',
      name: 'Common Phrases',
      iconAsset: 'assets/images/phrases/category_icon.png',
      description: 'Essential everyday phrases',
    ),
  ];

  static Category? getCategoryById(String id) {
    try {
      return categories.firstWhere((cat) => cat.id == id);
    } catch (e) {
      return null;
    }
  }
}

