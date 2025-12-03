import '../model/question.dart';
import 'package:uuid/uuid.dart';
class Answer {
  String id;
  String answerChoice;

  Answer({required this.answerChoice}): id = Uuid().v4();

  bool isCorrect(Question question){
    return answerChoice == question.correctAnswer;
  }
}