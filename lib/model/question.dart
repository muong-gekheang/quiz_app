import 'package:uuid/uuid.dart';
class Question {
  String id;
  String question;
  List<String> choices;
  String correctAnswer;

  Question({required this.question, required this.choices, required this.correctAnswer}): id = Uuid().v4();
}