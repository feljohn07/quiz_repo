import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider_quiz/models/question.dart';
import 'package:provider_quiz/repositories/lesson_repository.dart';

class QuizData extends ChangeNotifier {
  final LessonRepository _lessonRepository;

  QuizData(this._lessonRepository);

  int level = 0;
  int chapter = 0;
  int score = 0;
  List<Question> questions = [];

  bool isLoadingQuestions = false;

  Future<void> initialize(int level, int chapter) async {
    // TODO -> retrieve questions from Hive (database)
    this.level = level;
    this.chapter = chapter;

    questions = List<Question>.from(
      await _lessonRepository.getQuestions(level, chapter),
    );
    print(questions.length);
  }

  Question? get question {
    // TODO -> return the latest question
    return questions.elementAtOrNull(0);
  }

  Future<bool> check(String answerId) async {
    // checks the answer if correct or not,
    // if correct then remove the question from the questions list;
    // else return false, so that the question panel will close but, will return similar question after.

    if (questions.isNotEmpty && (questions[0].correctChoice == answerId)) {
      questions.removeAt(0);
      return true;
    } else {
      return false;
    }
  }

  Future<void> reset() async {
    _elapsedSeconds = 0;
    _isRunning = false;
    await initialize(1, 1);
    print('reset');
    notifyListeners();
  }

  // --------------- Timer -------------------
  int _elapsedSeconds = 0;
  Timer? _timer;
  bool _isRunning = false;

  int get elapsedSeconds => _elapsedSeconds;
  bool get isRunning => _isRunning;

  void startTimer() {
    if (_isRunning) return; // Prevent double start
    _isRunning = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedSeconds++;
      notifyListeners();
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void resetTimer() {
    _elapsedSeconds = 0;
    _isRunning = false;
    _timer?.cancel();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
