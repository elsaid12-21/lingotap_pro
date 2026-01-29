import 'package:flutter/foundation.dart';
import 'dart:math';
import '../models/vocab_item.dart';
import '../data/vocab_data.dart';
import '../services/storage_service.dart';

/// Question types for quiz
enum QuestionType {
  englishToArabic,
  arabicToEnglish,
  audioToText,
}

/// Quiz question model
class QuizQuestion {
  final VocabItem correctItem;
  final QuestionType type;
  final List<VocabItem> choices;
  final int correctIndex;

  QuizQuestion({
    required this.correctItem,
    required this.type,
    required this.choices,
    required this.correctIndex,
  });
}

/// Provider for quiz functionality
class QuizProvider extends ChangeNotifier {
  List<QuizQuestion> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  List<QuizQuestion> _wrongAnswers = [];
  bool _isQuizActive = false;
  String? _currentCategoryId;

  List<QuizQuestion> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  List<QuizQuestion> get wrongAnswers => _wrongAnswers;
  bool get isQuizActive => _isQuizActive;
  QuizQuestion? get currentQuestion =>
      _currentQuestionIndex < _questions.length
          ? _questions[_currentQuestionIndex]
          : null;

  /// Start a new quiz for a category
  Future<void> startQuiz(String categoryId) async {
    final items = VocabData.getItemsByCategory(categoryId);
    if (items.length < 4) {
      throw Exception('Not enough items in category for quiz');
    }

    _currentCategoryId = categoryId;
    _questions = _generateQuestions(items);
    _currentQuestionIndex = 0;
    _score = 0;
    _wrongAnswers = [];
    _isQuizActive = true;
    notifyListeners();
  }

  /// Generate 8 random questions
  List<QuizQuestion> _generateQuestions(List<VocabItem> items) {
    final random = Random();
    final questions = <QuizQuestion>[];
    final usedItems = <VocabItem>{};

    // Ensure we have at least 8 questions
    final questionCount = min(8, items.length);
    
    while (questions.length < questionCount && usedItems.length < items.length) {
      // Pick a random item that hasn't been used
      VocabItem correctItem;
      do {
        correctItem = items[random.nextInt(items.length)];
      } while (usedItems.contains(correctItem));
      usedItems.add(correctItem);

      // Pick random question type
      final questionType = QuestionType.values[random.nextInt(QuestionType.values.length)];

      // Generate wrong choices
      final wrongChoices = <VocabItem>[];
      while (wrongChoices.length < 3) {
        final wrongItem = items[random.nextInt(items.length)];
        if (wrongItem.id != correctItem.id && !wrongChoices.contains(wrongItem)) {
          wrongChoices.add(wrongItem);
        }
      }

      // Create choices list with correct answer
      final choices = <VocabItem>[...wrongChoices, correctItem];
      choices.shuffle(random);
      final correctIndex = choices.indexOf(correctItem);

      questions.add(QuizQuestion(
        correctItem: correctItem,
        type: questionType,
        choices: choices,
        correctIndex: correctIndex,
      ));
    }

    return questions;
  }

  /// Submit answer for current question
  Future<void> submitAnswer(int selectedIndex) async {
    if (!_isQuizActive || currentQuestion == null) return;

    final question = currentQuestion!;
    final isCorrect = selectedIndex == question.correctIndex;

    if (isCorrect) {
      _score++;
    } else {
      _wrongAnswers.add(question);
    }

    _currentQuestionIndex++;
    
    if (_currentQuestionIndex >= _questions.length) {
      // Quiz completed
      await _saveBestScore();
      _isQuizActive = false;
    }

    notifyListeners();
  }

  /// Save best score for category
  Future<void> _saveBestScore() async {
    if (_currentCategoryId == null) return;

    final bestScores = await StorageService.getBestScores();
    final currentBest = bestScores[_currentCategoryId] ?? 0;
    
    if (_score > currentBest) {
      await StorageService.setBestScore(_currentCategoryId!, _score);
    }
  }

  /// Get best score for category
  Future<int> getBestScore(String categoryId) async {
    final bestScores = await StorageService.getBestScores();
    return bestScores[categoryId] ?? 0;
  }

  /// Reset quiz state
  void reset() {
    _questions = [];
    _currentQuestionIndex = 0;
    _score = 0;
    _wrongAnswers = [];
    _isQuizActive = false;
    _currentCategoryId = null;
    notifyListeners();
  }
}

