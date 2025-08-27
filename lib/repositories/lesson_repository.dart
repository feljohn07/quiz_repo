import 'package:provider_quiz/models/chapter.dart';
import 'package:provider_quiz/models/level.dart';
import 'package:provider_quiz/models/question.dart';

abstract class LessonRepository {
  Future<void> init();
  Future<void> saveLevels(List<Level> levels);
  Future<List<Level>> getAllLevels();
  Future<Level?> getLevel(int level);
  Future<Chapter?> getChapter(int level, int chapter);
  Future<List<Question>> getQuestions(int level, int chapter);
}