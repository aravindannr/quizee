import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizee/data/repositories/quiz_repository.dart';
import 'package:quizee/presentation/bloc/quiz/quiz_cubit.dart';
import 'package:quizee/presentation/bloc/quiz/quiz_state.dart';
import 'package:quizee/presentation/screens/result/result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizCubit(quizRepository: QuizRepository())..startQuiz(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz'),
          centerTitle: true,
          leading: Icon(Icons.arrow_back),
        ),
        body: BlocConsumer<QuizCubit, QuizState>(
          listener: (context, state) {
            if (state is QuizFinished) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => ResultScreen(score: state.score),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is QuizLoaded) {
              final question = state.questions[state.currentQuestionIndex];
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Question',
                              style: const TextStyle(fontSize: 18,),
                            ),
                            Text(
                      '${state.currentQuestionIndex + 1}/${state.questions.length}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                          ],
                        ),
                        Container(decoration: BoxDecoration(
                          color: Color(0xFF7F22FE),
                          borderRadius: BorderRadius.circular(20)
                        
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                        child: Row(children: [
                          Image.asset("assets/images/ic_timer.png",height: 15,),
                          Text("  ${state.timer}s",style: TextStyle(color: Colors.white),)],),)
                      ],
                    ),
                     
                    const SizedBox(height: 16),
                    
                    const SizedBox(height: 16),
                    Text(
                      question.question,
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 32),
                    ...question.options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      return ElevatedButton(
                        onPressed: () {
                          context.read<QuizCubit>().answerQuestion(index);
                        },
                        child: Text(option),
                      );
                    }),
                  ],
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
