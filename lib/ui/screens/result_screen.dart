import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:quiz_app/model/quiz.dart';
import 'package:quiz_app/ui/widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  final ValueChanged<int> onChanged;
  final VoidCallback onRestart;
  final Quiz quiz;
  const ResultScreen({super.key, required this.quiz, required this. onRestart, required this.onChanged});

  void restartQuizIsClicked(){
    onChanged(0);
    quiz.answers.clear();
    onRestart();
  }
   
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.blue),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('You answered ${quiz.getScore()} of ${quiz.questions.length}', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),),

          Expanded(
            child: ListView.builder(
              itemCount: quiz.questions.length,
              itemBuilder: (context, index){
                return QuizQuestionRecap(quiz: quiz, questionNumber: index);
              },),), 
          
          SizedBox(height: 20),

          Padding(padding: EdgeInsets.all(20),
          child: AppButton('Restart Quiz', onTap: restartQuizIsClicked ),),
          
        ],
      ),
    );
  }
}


class QuizQuestionRecap extends StatelessWidget{
  final int questionNumber;
  final Quiz quiz;

  const QuizQuestionRecap({super.key, required this.quiz, required this.questionNumber});
  @override
  Widget build(BuildContext context) {
    final question = quiz.questions[questionNumber];
    final answer = quiz.answers[questionNumber];


    final int selectedIndex = question.choices.indexOf(answer.answerChoice);
    final int correctIndex = question.choices.indexOf(question.correctAnswer);


    Color bgColor = answer.isCorrect(question) ? Colors.green : Colors.red;
    IconData icon = Icons.check;

    Color getAnswerChoiceColor(int choiceIndex, int correctIndex, int selecetedIndex){
      if(choiceIndex == correctIndex){
        return Colors.green;
      }
      if(choiceIndex == selectedIndex){
        return Colors.red;
      }
      return Colors.black;
    }
    return Padding(padding: EdgeInsets.all(20),
    child: SizedBox(
      width: double.infinity,
        child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: bgColor,
            ),
            child: Text('${questionNumber + 1}', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),),
          ),
          SizedBox(width: 20,),
          Column(
            children: [
              Text(question.question, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              for(int i = 0; i<question.choices.length; i++)
                Row(
                  children: [
                    if(getAnswerChoiceColor(i, correctIndex, selectedIndex) == Colors.green) Icon(icon, color: Colors.black, size: 18,),
                    SizedBox(width: 8),
                    Text(question.choices[i], style: TextStyle(fontSize: 18, color: getAnswerChoiceColor(i, correctIndex, selectedIndex), fontWeight: FontWeight.bold),)
                  ],
                ) 
            ],
          )
        ],
      ),
    ),);
  }
}
 