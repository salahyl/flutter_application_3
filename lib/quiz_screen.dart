import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiz_cubit.dart';
import 'quiz_state.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text(
          'Flutter Quiz',
          style: TextStyle(color: Color(0xFFFFFFFF)),
        ),
        backgroundColor: Colors.black,
      ),
      body: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          if (state.isFinished == true) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Quiz Finished!',
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                  Text(
                    'Your Score: ${state.score}',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF5D8794),
                    ),
                    onPressed: () {
                      context.read<QuizCubit>().resetquiz();
                    },
                    child: const Text(
                      'Restart Quiz',
                      style: TextStyle(color: Color(0xFFC3D4D3)),
                    ),
                  ),
                ],
              ),
            );
          }

          final currentQuestion = context
              .read<QuizCubit>()
              .questions[state.currentIndex];

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Question ${state.currentIndex + 1}/${context.read<QuizCubit>().questions.length}',
                  style: const TextStyle(color: Colors.white54, fontSize: 16),
                ),
                const SizedBox(height: 20),
                Text(
                  currentQuestion.questiontext,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                ...List.generate(currentQuestion.options.length, (index) {
                  final optionText = currentQuestion.options[index];

                  Color buttonColor = Colors.grey[800]!;
                  if (state.selectedOptionIndex != null) {
                    final correctIndex = currentQuestion.correctansindex;
                    if (index == correctIndex) {
                      buttonColor = Color(0xFF519152);
                    } else if (index == state.selectedOptionIndex) {
                      buttonColor = Color(0xFF8A2222);
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        context.read<QuizCubit>().selectans(index);
                      },
                      child: Text(
                        optionText,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }),
                const Spacer(),
                if (state.selectedOptionIndex != null)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4B66AB),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      context.read<QuizCubit>().nextquestion();
                    },
                    child: Text(
                      state.currentIndex + 1 ==
                              context.read<QuizCubit>().questions.length
                          ? 'Finish Quiz'
                          : 'Next Question',
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
