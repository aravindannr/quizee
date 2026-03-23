import 'package:equatable/equatable.dart';
import 'package:quizee/data/models/question_model.dart';

abstract class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoaded extends QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int score;
  final int timer;

  const QuizLoaded({
    required this.questions,
    required this.currentQuestionIndex,
    required this.score,
    required this.timer,
  });

  @override
  List<Object> get props => [questions, currentQuestionIndex, score, timer];
}

class QuizFinished extends QuizState {
  final int score;

  const QuizFinished({required this.score});

  @override
  List<Object> get props => [score];
}
