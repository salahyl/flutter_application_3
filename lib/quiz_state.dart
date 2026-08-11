enum AnswerStatus { unanswered, correct, wrong }

//used this data struct (enum) as I searched for it.

class QuizState {
  final int currentIndex;
  final int score;
  final AnswerStatus status;
  final int? selectedOptionIndex;
  final bool isFinished;

  const QuizState({
    this.currentIndex = 0,
    this.score = 0,
    this.status = AnswerStatus.unanswered,
    this.selectedOptionIndex,
    this.isFinished = false,
  });
}
