import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_quiz/quiz_data.dart';

class QuestionPanel extends StatefulWidget {
  const QuestionPanel({super.key});

  @override
  State<QuestionPanel> createState() => _QuestionPanelState();
}

class _QuestionPanelState extends State<QuestionPanel> {
  @override
  Widget build(BuildContext context) {
    final timerProvider = Provider.of<QuizData>(context, listen: false);
    final questionData = context.watch<QuizData>();

    return Column(
      children: [
        Consumer<QuizData>(
          builder: (_, timer, __) {
            final minutes = (timer.elapsedSeconds ~/ 60).toString().padLeft(
              2,
              '0',
            );
            final seconds = (timer.elapsedSeconds % 60).toString().padLeft(
              2,
              '0',
            );

            return Text(
              "$minutes:$seconds",
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            );
          },
        ),

        Text(questionData.question?.question ?? 'no more questions'),

        ListView.builder(
          itemCount: questionData.question?.choices.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                timerProvider.pauseTimer();

                Navigator.of(context).pop();
                context.read<QuizData>().check(
                  questionData.question?.choices[index].choiceId ?? '',
                );
              },
              child: Text(questionData.question?.choices[index].choice ?? ''),
            );
          },
        ),
        // ElevatedButton(
        //   onPressed: () {
        //     timerProvider.pauseTimer();
        //     context.read<QuizData>().check('a');
        //     Navigator.of(context).pop();
        //   },
        //   child: Text('check'),
        // ),
      ],
    );
  }
}
