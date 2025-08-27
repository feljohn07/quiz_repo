import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:provider_quiz/models/level.dart';
import 'package:provider_quiz/quiz_data.dart';
import 'package:provider_quiz/repositories/implementations/hive_lesson_repository.dart';
import 'package:provider_quiz/utils/level_parser.dart';
import 'package:provider_quiz/widgets/question_panel.dart';

final lessonRepository = HiveLessonRepository();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  // await Hive.deleteFromDisk();
  await lessonRepository.init();
  await initializeQuestions();

  runApp(const MainApp());
}

Future<void> initializeQuestions() async {
  String jsonString = await rootBundle.loadString('assets/json/questions.json');
  await lessonRepository.saveLevels(
    LevelParser.fromJson(jsonDecode(jsonString)),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuizData(lessonRepository)..initialize(1, 1),
      child: MaterialApp(home: MainScreen()),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final timerProvider = Provider.of<QuizData>(context, listen: false);

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                timerProvider.startTimer();
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(child: QuestionPanel());
                  },
                );
              },
              child: Text('On Collision'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<QuizData>().reset();
              },
              child: Text('reset'),
            ),
          ],
        ),
      ),
    );
  }
}
