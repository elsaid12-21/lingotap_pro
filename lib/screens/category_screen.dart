import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../models/vocab_item.dart';
import '../data/vocab_data.dart';
import '../widgets/vocab_tile.dart';
import '../widgets/segmented_language_toggle.dart';
import '../providers/audio_provider.dart';
import 'vocab_detail_sheet.dart';
import 'quiz/quiz_screen.dart';
import '../providers/quiz_provider.dart';

/// Screen displaying vocabulary items for a selected category
class CategoryScreen extends StatefulWidget {
  final Category category;

  const CategoryScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _displayedItems = [];

  @override
  void initState() {
    super.initState();
    _displayedItems = VocabData.getItemsByCategory(widget.category.id);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _displayedItems = VocabData.getItemsByCategory(widget.category.id);
      } else {
        final allItems = VocabData.getItemsByCategory(widget.category.id);
        final lowerQuery = query.toLowerCase();
        _displayedItems = allItems.where((item) {
          return item.nameEn.toLowerCase().contains(lowerQuery) ||
              item.nameAr.contains(lowerQuery) ||
              item.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
        }).toList();
      }
    });
  }

  void _showVocabDetail(VocabItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => VocabDetailSheet(item: item),
    );
  }

  void _startQuiz() async {
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    try {
      await quizProvider.startQuiz(widget.category.id);
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const QuizScreen(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        actions: [
          // Language mode toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: SegmentedLanguageToggle(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search vocabulary...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          // Quiz button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _startQuiz,
                icon: const Icon(Icons.quiz),
                label: const Text('Start Quiz'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Vocabulary list
          Expanded(
            child: _displayedItems.isEmpty
                ? Center(
                    child: Text(
                      'No items found',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _displayedItems.length,
                    itemBuilder: (context, index) {
                      final item = _displayedItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: VocabTile(
                          item: item,
                          onTap: () {
                            // Play audio first
                            final audioProvider = Provider.of<AudioProvider>(context, listen: false);
                            audioProvider.playAsset(item.audioAsset, context);
                            // Then show detail sheet
                            _showVocabDetail(item);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

