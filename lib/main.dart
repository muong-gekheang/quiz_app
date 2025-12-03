import 'package:flutter/material.dart';
import 'package:quiz_app/model/question.dart';
import 'package:quiz_app/model/quiz.dart';
import 'ui/quiz_app.dart';
import 'data/quiz_repository.dart';

 
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  // 1 - Load the quiz data
  QuizRepository repository = QuizRepository();

  List<Question> questions = await repository.loadQuestion();
  Quiz quiz = Quiz(questions: questions);

  // 2 - Display the quiz
  runApp(QuizApp(quiz: quiz));
}
