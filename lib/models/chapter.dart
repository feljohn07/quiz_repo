import 'package:hive/hive.dart';
import 'package:provider_quiz/models/question.dart';
part 'chapter.g.dart';

@HiveType(typeId: 1)
class Chapter extends HiveObject {
  @HiveField(0)
  int chapter;

  @HiveField(1)
  List<Question> questions;

  Chapter({required this.chapter, required this.questions});
}