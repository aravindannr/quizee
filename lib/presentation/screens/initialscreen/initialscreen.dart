import 'package:flutter/material.dart';
import 'package:quizee/presentation/screens/quiz/quiz_screen.dart';

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const QuizScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Center(
                child: Image(
                  image: AssetImage('assets/images/intro_image.png'),
                  width: 133,
                  height: 104,
                ),
              ), const SizedBox(height: 100,),
              const Align(
                child: Text("Ready to Test Your Knowledge?",
                style: TextStyle(
                  fontSize: 32,fontWeight: FontWeight.w500,
                ),),
              ),
              const SizedBox(height: 5,),
              const Text("Take the quiz and see how much you know.\n Challenge yourself now!",
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF737373)
              ),),
              const SizedBox(height: 10,),
          
                   SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _navigateToHome,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7F22FE),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Start Quiz',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white
                  ),
                ),
              ),
            ),
          
            ],
          ),
        ),
      ),
    );
  }
}
