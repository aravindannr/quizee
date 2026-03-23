import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quizee/data/models/quiz_result_model.dart';
import 'package:quizee/presentation/screens/initialscreen/initialscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(QuizResultAdapter());
  await Hive.openBox<QuizResult>('quizResults');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
      return MaterialApp(
        title: 'Quizee',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'DM Sans',
          colorScheme:
              ColorScheme.fromSeed(seedColor: const Color(0xFF7F22FE)),
          primaryColor: const Color(0xFF7F22FE),
        ),
        home: const InitialScreen(),
      
    );
  }
}
