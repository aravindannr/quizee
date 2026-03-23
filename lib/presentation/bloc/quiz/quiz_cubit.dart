import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizee/data/models/quiz_result_model.dart';
import 'package:quizee/data/repositories/quiz_repository.dart';
import 'package:quizee/presentation/bloc/quiz/quiz_state.dart';
import 'package:hive/hive.dart';

class QuizCubit extends Cubit<QuizState> {
  final QuizRepository quizRepository;
  late final Box<QuizResult> quizResultBox;

  late Timer _timer;
  int _timeTaken = 0;

  QuizCubit({required this.quizRepository}) : super(QuizInitial()) {
    quizResultBox = Hive.box<QuizResult>('quizResults');
  }

  void startQuiz() {
    final questions = quizRepository.getQuestions();
    emit(QuizLoaded(
      questions: questions,
      currentQuestionIndex: 0,
      score: 0,
      timer: 30,
    ));
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state is QuizLoaded) {
        final loadedState = state as QuizLoaded;
        if (loadedState.timer > 0) {
          _timeTaken++;
          emit(QuizLoaded(
            questions: loadedState.questions,
            currentQuestionIndex: loadedState.currentQuestionIndex,
            score: loadedState.score,
            timer: loadedState.timer - 1,
          ));
        } else {
          _timer.cancel();
          answerQuestion(-1); // Times up
        }
      }
    });
  }

  void answerQuestion(int selectedAnswerIndex) {
    _timer.cancel();
    if (state is QuizLoaded) {
      final loadedState = state as QuizLoaded;
      final currentQuestion = loadedState.questions[loadedState.currentQuestionIndex];
      int score = loadedState.score;
      if (selectedAnswerIndex == currentQuestion.correctAnswerIndex) {
        score++;
      }

      final result = QuizResult(
        question: currentQuestion.question,
        score: selectedAnswerIndex == currentQuestion.correctAnswerIndex ? 1 : 0,
        timeTaken: _timeTaken,
      );
      quizResultBox.add(result);

      _timeTaken = 0;

      if (loadedState.currentQuestionIndex < loadedState.questions.length - 1) {
        emit(QuizLoaded(
          questions: loadedState.questions,
          currentQuestionIndex: loadedState.currentQuestionIndex + 1,
          score: score,
          timer: 30,
        ));
        _startTimer();
      } else {
        emit(QuizFinished(score: score));
      }
    }
  }

  @override
  Future<void> close() {
    _timer.cancel();
    return super.close();
  }
}
