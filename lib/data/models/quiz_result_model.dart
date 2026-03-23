import 'package:hive/hive.dart';

part 'quiz_result_model.g.dart';

@HiveType(typeId: 0)
class QuizResult extends HiveObject {
  @HiveField(0)
  final String question;

  @HiveField(1)
  final int score;

  @HiveField(2)
  final int timeTaken;

  QuizResult({
    required this.question,
    required this.score,
    required this.timeTaken,
  });
}
