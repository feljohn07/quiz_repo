import 'package:hive/hive.dart';
import 'package:provider_quiz/models/chapter.dart';
part 'level.g.dart';

@HiveType(typeId: 0)
class Level extends HiveObject {
  @HiveField(0)
  int level;

  @HiveField(1)
  List<Chapter> chapters;

  Level({required this.level, required this.chapters});
}
