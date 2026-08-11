import 'package:flutter_bloc/flutter_bloc.dart';
import 'questions.dart';
import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(const QuizState());
  final List<Questions> questions = [
    Questions(
      questiontext: 'Which language does Flutter use?',
      options: ['Dart', 'C++', 'python', 'java'],
      correctansindex: 0,
    ),
    Questions(
      questiontext:
          'Which widget should you choose if you need to overlay text directly on top of an image asset?',
      options: ['Row', 'column', 'Stack', 'ListView'],
      correctansindex: 2,
    ),
    Questions(
      questiontext: 'Who developed flutter',
      options: ['Facebook', 'Apple', 'Google', 'Microsoft'],
      correctansindex: 2,
    ),
    Questions(
      questiontext:
          'What widget is used to create a scrollable list in Flutter?',
      options: ['Column', 'Row ', 'Container', 'ListView'],
      correctansindex: 3,
    ),
    Questions(
      questiontext: 'How do you add an external package in a Flutter project? ',
      options: [
        'Add the package name to the pubspec.yaml file.',
        'Import the package in main.dart',
        'Add the package in build.gradle',
        'Add the package in AndroidManifest.xml.',
      ],
      correctansindex: 0,
    ),
  ];
  void selectans(int tappedindex) {
    if (state.selectedOptionIndex != null) return;
    final currentQuestion = questions[state.currentIndex];
    final isCorrect = tappedindex == currentQuestion.correctansindex;
    emit(
      QuizState(
        currentIndex: state.currentIndex,
        score: isCorrect ? state.score + 1 : state.score,
        status: isCorrect ? AnswerStatus.correct : AnswerStatus.wrong,
        selectedOptionIndex: tappedindex,
        isFinished: state.isFinished,
      ),
    );
  }

  void nextquestion() {
    if (state.currentIndex + 1 < questions.length) {
      emit(
        QuizState(
          currentIndex: state.currentIndex + 1,
          score: state.score,
          status: AnswerStatus.unanswered,
          isFinished: false,
        ),
      );
    } else {
      emit(
        QuizState(
          currentIndex: state.currentIndex,
          score: state.score,
          status: state.status,
          selectedOptionIndex: state.selectedOptionIndex,
          isFinished: true,
        ),
      );
    }
  }

  void resetquiz() {
    emit(const QuizState());
  }
}
