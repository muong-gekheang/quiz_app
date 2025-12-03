import '../model/answer.dart';
import '../model/question.dart';
import 'package:uuid/uuid.dart';
class Quiz {
  String id;
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions}): id = Uuid().v4();

  int getScore(){
    int totalScore = 0;
    for(int i = 0; i<answers.length; i++){
      if(answers[i].isCorrect(questions[i])){
        totalScore += 1;
      }
    }
    return totalScore;
  }

}
 