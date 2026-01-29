import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/audio_provider.dart';
import 'quiz_result_screen.dart';

/// Screen for taking a quiz
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quiz, child) {
          final question = quiz.currentQuestion;
          
          if (question == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final questionNumber = quiz.currentQuestionIndex + 1;
          final totalQuestions = quiz.questions.length;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress indicator
                Text(
                  'Question $questionNumber of $totalQuestions',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: questionNumber / totalQuestions,
                  minHeight: 8,
                ),
                const SizedBox(height: 24),
                // Question
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getQuestionText(question),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (question.type == QuestionType.audioToText) ...[
                          const SizedBox(height: 16),
                          Consumer<AudioProvider>(
                            builder: (context, audio, child) {
                              final isPlaying = audio.currentPlayingAsset == question.correctItem.audioAsset && audio.isPlaying;
                              
                              return ElevatedButton.icon(
                                onPressed: isPlaying
                                    ? () => audio.stop()
                                    : () => audio.playAsset(question.correctItem.audioAsset, context),
                                icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                                label: Text(isPlaying ? 'Stop Audio' : 'Play Audio'),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Choices
                Expanded(
                  child: ListView.builder(
                    itemCount: question.choices.length,
                    itemBuilder: (context, index) {
                      final choice = question.choices[index];
                      final choiceText = _getChoiceText(choice, question);
                      
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: ElevatedButton(
                          onPressed: () {
                            quiz.submitAnswer(index);
                            if (!quiz.isQuizActive) {
                              // Quiz completed, navigate to results
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const QuizResultScreen(),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            alignment: Alignment.centerLeft,
                          ),
                          child: Text(
                            choiceText,
                            style: theme.textTheme.titleMedium,
                            textAlign: TextAlign.left,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getQuestionText(QuizQuestion question) {
    switch (question.type) {
      case QuestionType.englishToArabic:
        return 'What is the Arabic translation of "${question.correctItem.nameEn}"?';
      case QuestionType.arabicToEnglish:
        return 'What is the English translation of "${question.correctItem.nameAr}"?';
      case QuestionType.audioToText:
        return 'Which word is this?';
    }
  }

  String _getChoiceText(dynamic choice, QuizQuestion question) {
    switch (question.type) {
      case QuestionType.englishToArabic:
        return choice.nameAr;
      case QuestionType.arabicToEnglish:
        return choice.nameEn;
      case QuestionType.audioToText:
        return '${choice.nameEn} / ${choice.nameAr}';
    }
  }
}

