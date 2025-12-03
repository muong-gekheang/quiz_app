import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:quiz_app/model/question.dart';

class QuizRepository {
  Future<List<Question>> loadQuestion() async{
    final String content = await rootBundle.loadString('assets/quiz.json');

    final List<dynamic> jsonData = jsonDecode(content);

    return jsonData.map((q) => Question(question: q['question'], choices: (q['choices'] as List<dynamic>).map((c) => c.toString()).toList(), correctAnswer: q['correctAnswer'])).toList();

  }
}
