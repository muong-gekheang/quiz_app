import 'package:flutter/material.dart';
import 'package:quiz_app/model/answer.dart';
import 'package:quiz_app/model/question.dart';
 
class QuestionScreen extends StatelessWidget {
  final ValueChanged<int> onChanged; // this is used to track the question index
  final ValueChanged<String> onAnswerSelected; // this is sued to track the selected answer
  final Question question;
  const QuestionScreen({super.key, required this.onChanged, required this.onAnswerSelected, required this.question});
  
  
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(color: Colors.blue),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(question.question, style: TextStyle(color: Colors.white, fontSize: 40)),
          SizedBox(height: 20),
          Column(
            children: [
              for(int i =  0; i<question.choices.length; i++)
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: AnswerButton(answerText: question.choices[i], selectedButton: () { 
                  onAnswerSelected(question.choices[i]);
                  }
                  ),
                )
            ],
          )
        ],
      ),
    );
  }
}

class AnswerButton extends StatelessWidget {
  final String answerText;
  final VoidCallback selectedButton;
  const AnswerButton({super.key, required this.answerText, required this.selectedButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          ElevatedButton(
            onPressed:selectedButton,
            style: ElevatedButton.styleFrom(
              elevation: 8,
              backgroundColor: Colors.white,
              shadowColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(answerText, style: TextStyle(color: Colors.black, fontSize: 30),),
          )
        ],
      ),
    );
  }
}

