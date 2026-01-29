import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/quiz_provider.dart';
import '../../widgets/vocab_tile.dart';
import '../vocab_detail_sheet.dart';
import '../../providers/audio_provider.dart';

/// Screen displaying quiz results
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quiz, child) {
          final totalQuestions = quiz.questions.length;
          final score = quiz.score;
          final percentage = (score / totalQuestions * 100).round();
          final isPerfect = score == totalQuestions;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Score card
                Card(
                  color: isPerfect
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Icon(
                          isPerfect ? Icons.emoji_events : Icons.quiz,
                          size: 64,
                          color: isPerfect
                              ? theme.colorScheme.onPrimaryContainer
                              : theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Score: $score / $totalQuestions',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isPerfect
                                ? theme.colorScheme.onPrimaryContainer
                                : null,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$percentage%',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: isPerfect
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Wrong answers section
                if (quiz.wrongAnswers.isNotEmpty) ...[
                  Text(
                    'Review Wrong Answers',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...quiz.wrongAnswers.map((question) {
                    final item = question.correctItem;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Card(
                        color: theme.colorScheme.errorContainer.withOpacity(0.3),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Correct answer:',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              VocabTile(
                                item: item,
                                onTap: () {
                                  final audioProvider = Provider.of<AudioProvider>(context, listen: false);
                                  audioProvider.playAsset(item.audioAsset, context);
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) => VocabDetailSheet(item: item),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
                const SizedBox(height: 24),
                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Back to Category'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // Reset and start new quiz
                          quiz.reset();
                          Navigator.pop(context);
                        },
                        child: const Text('Try Again'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

